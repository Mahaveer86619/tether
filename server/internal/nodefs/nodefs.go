// Package nodefs reads, writes and edits single files on a device, for the
// hub's read_file, write_file and edit_file tools. Paths arrive already
// resolved; which paths are allowed is decided by the hub.
package nodefs

import (
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"strings"
)

const (
	// A read carries at most this much; what is over it is flagged.
	DefaultMaxBytes = 128 << 10
	MaxBytes        = 1 << 20
	// A file larger than this is not read as text at all.
	maxFileBytes = 64 << 20
	DefaultMode  = os.FileMode(0o644)
)

type Result struct {
	OK    bool
	Error string
	// Read: the lines asked for, joined by \n.
	Content   string
	Truncated bool
	// The file's size and line count after the operation.
	Size  int64
	Lines int
	// Read: the 1-based line Content starts at.
	FirstLine int
	// Edit: how many occurrences were replaced.
	Replacements int
	Path         string
}

func fail(path, msg string) Result { return Result{Path: path, Error: msg} }

// Read returns limit lines of path from line offset (1-based). A file that
// is not text, or is larger than maxFileBytes, is refused rather than
// turned into noise.
func Read(path string, offset, limit int, maxBytes int64) Result {
	if path == "" {
		return fail(path, "read_file needs a path")
	}
	st, err := os.Stat(path)
	switch {
	case err != nil:
		return fail(path, describe(err, path))
	case st.IsDir():
		return fail(path, path+" is a folder, not a file")
	case st.Size() > maxFileBytes:
		return fail(path, fmt.Sprintf("%s is %d bytes, too large to read as text; use run with head, tail or grep", path, st.Size()))
	}
	b, err := os.ReadFile(path)
	if err != nil {
		return fail(path, describe(err, path))
	}
	if isBinary(b) {
		return fail(path, path+" is not a text file")
	}
	if maxBytes <= 0 {
		maxBytes = DefaultMaxBytes
	}
	maxBytes = min(maxBytes, MaxBytes)
	text := strings.ReplaceAll(string(b), "\r\n", "\n")
	lines := strings.Split(strings.TrimSuffix(text, "\n"), "\n")
	if text == "" {
		lines = nil
	}
	res := Result{OK: true, Path: path, Size: st.Size(), Lines: len(lines), FirstLine: 1}
	from := max(0, offset-1)
	if from >= len(lines) {
		res.FirstLine = len(lines) + 1
		return res
	}
	res.FirstLine = from + 1
	lines = lines[from:]
	if limit > 0 && len(lines) > limit {
		lines, res.Truncated = lines[:limit], true
	}
	kept, used := lines[:0], int64(0)
	for _, l := range lines {
		if used+int64(len(l))+1 > maxBytes && len(kept) > 0 {
			res.Truncated = true
			break
		}
		kept = append(kept, l)
		used += int64(len(l)) + 1
	}
	res.Content = strings.Join(kept, "\n")
	return res
}

// Write replaces path's content, or appends to it, making the parent
// folders it needs. It is not atomic: a reader may see a half-written file.
func Write(path, content string, mode os.FileMode, appendTo bool) Result {
	if path == "" {
		return fail(path, "write_file needs a path")
	}
	if st, err := os.Stat(path); err == nil && st.IsDir() {
		return fail(path, path+" is a folder, not a file")
	}
	if dir := filepath.Dir(path); dir != "" {
		if err := os.MkdirAll(dir, 0o755); err != nil {
			return fail(path, describe(err, dir))
		}
	}
	if mode == 0 {
		mode = DefaultMode
	}
	flags := os.O_CREATE | os.O_WRONLY | os.O_TRUNC
	if appendTo {
		flags = os.O_CREATE | os.O_WRONLY | os.O_APPEND
	}
	f, err := os.OpenFile(path, flags, mode)
	if err != nil {
		return fail(path, describe(err, path))
	}
	_, werr := f.WriteString(content)
	cerr := f.Close()
	if werr == nil {
		werr = cerr
	}
	if werr != nil {
		return fail(path, describe(werr, path))
	}
	return stat(path)
}

// Edit replaces oldString with newString in path. The match must be exact
// and, unless replaceAll, must be the only one: an ambiguous edit is
// refused rather than guessed at.
func Edit(path, oldString, newString string, replaceAll bool) Result {
	switch {
	case path == "":
		return fail(path, "edit_file needs a path")
	case oldString == "":
		return fail(path, "edit_file needs old_string; to replace the whole file use write_file")
	case oldString == newString:
		return fail(path, "old_string and new_string are the same")
	}
	b, err := os.ReadFile(path)
	if err != nil {
		return fail(path, describe(err, path))
	}
	text := string(b)
	crlf := strings.Contains(text, "\r\n")
	flat := text
	if crlf {
		flat = strings.ReplaceAll(text, "\r\n", "\n")
	}
	want := strings.ReplaceAll(oldString, "\r\n", "\n")
	n := strings.Count(flat, want)
	switch {
	case n == 0:
		return fail(path, "old_string is not in "+path+"; read_file it and copy the text exactly, whitespace included")
	case n > 1 && !replaceAll:
		return fail(path, fmt.Sprintf("old_string appears %d times in %s; include more surrounding text, or pass replace_all", n, path))
	}
	out := strings.ReplaceAll(flat, want, strings.ReplaceAll(newString, "\r\n", "\n"))
	if crlf {
		out = strings.ReplaceAll(out, "\n", "\r\n")
	}
	mode := DefaultMode
	if st, err := os.Stat(path); err == nil {
		mode = st.Mode().Perm()
	}
	if err := os.WriteFile(path, []byte(out), mode); err != nil {
		return fail(path, describe(err, path))
	}
	res := stat(path)
	res.Replacements = n
	return res
}

func stat(path string) Result {
	res := Result{OK: true, Path: path}
	st, err := os.Stat(path)
	if err != nil {
		return res
	}
	res.Size = st.Size()
	if b, err := os.ReadFile(path); err == nil {
		text := strings.ReplaceAll(string(b), "\r\n", "\n")
		if text != "" {
			res.Lines = len(strings.Split(strings.TrimSuffix(text, "\n"), "\n"))
		}
	}
	return res
}

// describe turns a filesystem error into something a model can act on.
func describe(err error, path string) string {
	switch {
	case errors.Is(err, os.ErrNotExist):
		return "there is no " + path + " on this device"
	case errors.Is(err, os.ErrPermission):
		return "this device's user may not open " + path
	}
	return err.Error()
}

// isBinary says whether b looks like something other than text: a NUL byte
// in the first part of it.
func isBinary(b []byte) bool {
	head := b
	if len(head) > 8<<10 {
		head = head[:8<<10]
	}
	for _, c := range head {
		if c == 0 {
			return true
		}
	}
	return false
}
