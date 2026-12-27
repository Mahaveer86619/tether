package hub

import (
	"context"
	"fmt"
	"strings"

	"github.com/Mahaveer86619/tether/server/internal/skillpacks"
)

var skillPackTools = []mcpTool{
	{
		Name: "read_skill_file",
		Description: "Read one of the files a skill brings with it: the references, checklists, templates and scripts its text points at. " +
			"read_skill lists them at the top of the skill; pass the skill's name and the file's path as listed. Only that skill's own folder can be read.",
		InputSchema: schema([]string{"name", "path"}, map[string]string{
			"name": "string: the skill, as list_skills gives it",
			"path": "string: the file, relative to the skill's folder, e.g. references/checklist.md",
		}),
		Example: `{"name":"impeccable","path":"references/critique.md"}`,
		call:    (*Hub).mcpReadSkillFile,
	},
	{
		Name: "list_skill_packs",
		Description: "List the skill packs the hub has: the git repositories it keeps skills from, each with the commit it is pinned to, how many skills it provides and anything it could not use. " +
			"Use it when the user asks where a skill came from, or what skills are available and from whom.",
		InputSchema: schema(nil, nil),
		Example:     `{}`,
		call:        (*Hub).mcpListSkillPacks,
	},
	{
		Name: "sync_skill_packs",
		Description: "Start a fetch of the skill packs now instead of waiting for the daily one, and report what each added, updated or could not use. " +
			"Use it after adding a pack, or when the user says a pack has changed upstream.",
		InputSchema: schema(nil, map[string]string{
			"pack": "string: just this one, by id; omit for all of them",
		}),
		Example: `{"pack":"impeccable"}`,
		call:    (*Hub).mcpSyncSkillPacks,
	},
}

func (h *Hub) mcpReadSkillFile(caller identity, args map[string]any) (string, error) {
	name := str(args, "name")
	s, err := h.lib().Get(name)
	if err != nil || s.Status == "dismissed" {
		return "", fmt.Errorf("no skill called %q; list_skills shows them", name)
	}
	if s.Dir == "" {
		return "", fmt.Errorf("%s has no files of its own; read_skill gives the whole of it", name)
	}
	rel := str(args, "path")
	text, truncated, err := skillpacks.ReadFile(s.Dir, rel)
	if err != nil {
		if len(s.Files) > 0 {
			return "", fmt.Errorf("%s; %s has: %s", err, name, strings.Join(clipList(s.Files, 20), ", "))
		}
		return "", err
	}
	if truncated {
		return fmt.Sprintf("%s/%s, first %d KB of it:\n\n%s", name, rel, skillpacks.MaxFileBytes>>10, text), nil
	}
	return text, nil
}

func (h *Hub) mcpListSkillPacks(caller identity, _ map[string]any) (string, error) {
	h.mu.Lock()
	list := h.packs()
	h.mu.Unlock()
	if len(list) == 0 {
		return "No skill packs. The hub only has the skills it learned from this user.", nil
	}
	out := make([]map[string]any, 0, len(list))
	for _, p := range list {
		m := map[string]any{"id": p.ID, "repo": p.Repo, "commit": short(p.Commit), "skills": p.Found, "enabled": p.Enabled}
		if p.Note != "" {
			m["note"] = p.Note
		}
		if len(p.Skipped) > 0 {
			m["could_not_use"] = clipList(p.Skipped, 10)
		}
		out = append(out, m)
	}
	return jsonText(out)
}

func (h *Hub) mcpSyncSkillPacks(caller identity, args map[string]any) (string, error) {
	res := h.syncPacks(context.Background(), str(args, "pack"))
	if len(res) == 0 {
		return "Nothing to sync: no pack matched.", nil
	}
	return jsonText(res)
}

func clipList(xs []string, n int) []string {
	if len(xs) <= n {
		return xs
	}
	out := append([]string(nil), xs[:n]...)
	return append(out, fmt.Sprintf("… and %d more", len(xs)-n))
}
