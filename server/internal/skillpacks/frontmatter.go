package skillpacks

import (
	"errors"
	"regexp"
	"strings"
	"unicode/utf8"
)

// The front matter of a SKILL.md, as the packs in the wild actually write it:
// quoted descriptions with colons in them, folded block scalars, and keys
// Tether does not use sitting alongside the ones it does.

type parsed struct {
	name        string
	description string
	userOnly    bool
}

var (
	packNameRe = regexp.MustCompile(`^[a-z0-9][a-z0-9-]{1,63}$`)
	// A skill is read by every session; it must say where a secret lives,
	// never hold one. Same idea as the library's own check.
	secretLike = []*regexp.Regexp{
		regexp.MustCompile(`-----BEGIN [A-Z ]*PRIVATE KEY-----`),
		regexp.MustCompile(`\bAKIA[0-9A-Z]{16}\b`),
		regexp.MustCompile(`\bgh[pousr]_[A-Za-z0-9]{30,}`),
	}
)

const (
	minPackDescription = 12
	// Long, but these are the trigger lines a model reads to choose; the
	// prompt clips them, the library keeps them whole.
	maxPackDescription = 2000
)

func parse(md string) (parsed, error) {
	s := strings.ReplaceAll(md, "\r\n", "\n")
	s = strings.TrimPrefix(s, string([]byte{0xEF, 0xBB, 0xBF}))
	s = strings.TrimLeft(s, " \t\n")
	if !strings.HasPrefix(s, "---\n") {
		return parsed{}, errors.New("no front matter")
	}
	rest := s[4:]
	end := strings.Index(rest, "\n---")
	if end < 0 {
		return parsed{}, errors.New("the front matter is not closed")
	}
	fields := parseFields(rest[:end])

	p := parsed{name: fields["name"], description: fields["description"]}
	p.userOnly = isTrue(fields["disable-model-invocation"])

	switch {
	case p.name == "":
		return parsed{}, errors.New("the front matter has no name")
	case !packNameRe.MatchString(p.name):
		return parsed{}, errors.New("the name " + p.name + " is not lower case letters, digits and dashes")
	}
	n := utf8.RuneCountInString(p.description)
	if n < minPackDescription {
		return parsed{}, errors.New("the description does not say when to use the skill")
	}
	if n > maxPackDescription {
		return parsed{}, errors.New("the description is too long to be a trigger line")
	}
	for _, re := range secretLike {
		if re.MatchString(md) {
			return parsed{}, errors.New("it holds what looks like a credential")
		}
	}
	return p, nil
}

// parseFields reads top-level `key: value` pairs, including the folded and
// literal block scalars (`>`, `|`) that several packs use for a long
// description. Nested maps are skipped: only the top level is of interest.
func parseFields(front string) map[string]string {
	out := map[string]string{}
	lines := strings.Split(front, "\n")
	for i := 0; i < len(lines); i++ {
		line := lines[i]
		if line == "" || strings.HasPrefix(line, "#") || line[0] == ' ' || line[0] == '\t' || line[0] == '-' {
			continue
		}
		k, v, ok := strings.Cut(line, ":")
		if !ok {
			continue
		}
		key := strings.TrimSpace(k)
		v = strings.TrimSpace(v)
		if v == ">" || v == "|" || v == ">-" || v == "|-" || v == ">+" || v == "|+" {
			var block []string
			for i+1 < len(lines) {
				next := lines[i+1]
				if next != "" && !strings.HasPrefix(next, " ") && !strings.HasPrefix(next, "\t") {
					break
				}
				block = append(block, strings.TrimSpace(next))
				i++
			}
			out[key] = strings.TrimSpace(strings.Join(block, " "))
			continue
		}
		out[key] = unquote(v)
	}
	return out
}

func unquote(v string) string {
	if len(v) >= 2 {
		if (v[0] == '"' && v[len(v)-1] == '"') || (v[0] == '\'' && v[len(v)-1] == '\'') {
			inner := v[1 : len(v)-1]
			if v[0] == '"' {
				inner = strings.ReplaceAll(inner, `\"`, `"`)
			}
			return inner
		}
	}
	return v
}

func isTrue(v string) bool {
	switch strings.ToLower(strings.TrimSpace(v)) {
	case "true", "yes", "on", "1":
		return true
	}
	return false
}
