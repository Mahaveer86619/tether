package jobs

import (
	"path/filepath"
	"runtime"
	"testing"
)

func TestExpandPathExpandsHomeAndEnv(t *testing.T) {
	home := t.TempDir()
	t.Setenv("HOME", home)
	t.Setenv("USERPROFILE", home)
	t.Setenv("TETHER_TEST_DIR", "mydir")

	if got := expandPath("~"); got != filepath.Clean(home) {
		t.Fatalf("~ = %q", got)
	}
	if got := expandPath("~/work"); got != filepath.Clean(filepath.Join(home, "work")) {
		t.Fatalf("~/work = %q", got)
	}
	if got := expandPath("$TETHER_TEST_DIR/sub"); got != filepath.Clean(filepath.Join("mydir", "sub")) {
		t.Fatalf("$env = %q", got)
	}
	if runtime.GOOS == "windows" {
		if got := expandPath(`%TETHER_TEST_DIR%\sub`); got != filepath.Clean(filepath.Join("mydir", "sub")) {
			t.Fatalf("%%env%% = %q", got)
		}
	}
}
