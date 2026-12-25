package nodefs

import (
	"os"
	"path/filepath"
	"strings"
	"testing"
)

func write(t *testing.T, name, content string) string {
	t.Helper()
	p := filepath.Join(t.TempDir(), name)
	if err := os.WriteFile(p, []byte(content), 0o600); err != nil {
		t.Fatal(err)
	}
	return p
}

func TestReadGivesTheWholeFileAndItsCounts(t *testing.T) {
	p := write(t, "a.txt", "one\ntwo\nthree\n")
	res := Read(p, 0, 0, 0)
	if !res.OK {
		t.Fatalf("read failed: %s", res.Error)
	}
	if res.Content != "one\ntwo\nthree" {
		t.Errorf("content %q", res.Content)
	}
	if res.Lines != 3 || res.FirstLine != 1 || res.Truncated {
		t.Errorf("lines %d, first %d, truncated %t", res.Lines, res.FirstLine, res.Truncated)
	}
}

func TestReadPagesWithOffsetAndLimitAndFlagsWhatItCut(t *testing.T) {
	p := write(t, "a.txt", "1\n2\n3\n4\n5\n")
	res := Read(p, 2, 2, 0)
	if res.Content != "2\n3" || res.FirstLine != 2 {
		t.Errorf("content %q from line %d, want 2\\n3 from 2", res.Content, res.FirstLine)
	}
	if !res.Truncated {
		t.Error("a page that stops short of the end must be flagged truncated")
	}
	if last := Read(p, 4, 10, 0); last.Truncated {
		t.Error("a page that reaches the end must not be flagged truncated")
	}
}

func TestReadStopsAtTheByteCapAndSaysSo(t *testing.T) {
	p := write(t, "a.txt", strings.Repeat("0123456789\n", 100))
	res := Read(p, 0, 0, 40)
	if !res.Truncated {
		t.Fatal("a 1100 byte file under a 40 byte cap was not flagged truncated")
	}
	if len(res.Content) > 40 {
		t.Errorf("kept %d bytes, over the 40 byte cap", len(res.Content))
	}
}

func TestReadRefusesAFolderAMissingFileAndSomethingBinary(t *testing.T) {
	dir := t.TempDir()
	if res := Read(dir, 0, 0, 0); res.OK {
		t.Error("a folder should not read as a file")
	}
	if res := Read(filepath.Join(dir, "none"), 0, 0, 0); res.OK || !strings.Contains(res.Error, "no ") {
		t.Errorf("a missing file should say so, got %+v", res)
	}
	bin := filepath.Join(dir, "b.bin")
	os.WriteFile(bin, []byte{'a', 0, 'b'}, 0o600)
	if res := Read(bin, 0, 0, 0); res.OK || !strings.Contains(res.Error, "not a text file") {
		t.Errorf("a binary file should be refused, got %+v", res)
	}
}

func TestWriteReplacesAppendsAndMakesTheFoldersItNeeds(t *testing.T) {
	p := filepath.Join(t.TempDir(), "deep", "down", "notes.md")
	if res := Write(p, "first\n", 0, false); !res.OK || res.Lines != 1 {
		t.Fatalf("write: %+v", res)
	}
	if res := Write(p, "second\n", 0, true); !res.OK || res.Lines != 2 {
		t.Fatalf("append: %+v", res)
	}
	b, err := os.ReadFile(p)
	if err != nil || string(b) != "first\nsecond\n" {
		t.Fatalf("file holds %q (%v)", b, err)
	}
	if res := Write(p, "only\n", 0, false); !res.OK || res.Lines != 1 {
		t.Fatalf("replace: %+v", res)
	}
}

func TestEditReplacesExactlyOnceAndRefusesWhatItCannotPlace(t *testing.T) {
	p := write(t, "Dockerfile", "FROM node:18\nRUN npm ci\n")
	res := Edit(p, "FROM node:18", "FROM node:22", false)
	if !res.OK || res.Replacements != 1 {
		t.Fatalf("edit: %+v", res)
	}
	b, _ := os.ReadFile(p)
	if string(b) != "FROM node:22\nRUN npm ci\n" {
		t.Fatalf("file holds %q", b)
	}
	if miss := Edit(p, "FROM node:18", "x", false); miss.OK || !strings.Contains(miss.Error, "not in") {
		t.Errorf("an absent match should say so, got %+v", miss)
	}
}

func TestAnAmbiguousEditIsRefusedUnlessEveryMatchIsWanted(t *testing.T) {
	p := write(t, "a.txt", "port = 80\nport = 80\n")
	res := Edit(p, "port = 80", "port = 443", false)
	if res.OK {
		t.Fatal("two matches should be refused, not guessed at")
	}
	if !strings.Contains(res.Error, "2 times") || !strings.Contains(res.Error, "replace_all") {
		t.Errorf("the refusal should say how many and what to do: %q", res.Error)
	}
	all := Edit(p, "port = 80", "port = 443", true)
	if !all.OK || all.Replacements != 2 {
		t.Fatalf("replace_all: %+v", all)
	}
	b, _ := os.ReadFile(p)
	if string(b) != "port = 443\nport = 443\n" {
		t.Fatalf("file holds %q", b)
	}
}

func TestAnEditKeepsTheFilesLineEndings(t *testing.T) {
	p := write(t, "a.txt", "one\r\ntwo\r\n")
	if res := Edit(p, "two", "three", false); !res.OK {
		t.Fatalf("edit: %+v", res)
	}
	b, _ := os.ReadFile(p)
	if string(b) != "one\r\nthree\r\n" {
		t.Fatalf("file holds %q, want its CRLF kept", b)
	}
}
