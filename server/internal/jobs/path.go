package jobs

import (
	"os"
	"path/filepath"
	"regexp"
	"runtime"
	"strings"
)

var winEnvRe = regexp.MustCompile(`%([^%]+)%`)

func expandPath(path string) string {
	if path == "" {
		return path
	}
	if path == "~" {
		if home, err := os.UserHomeDir(); err == nil {
			return home
		}
	}
	if strings.HasPrefix(path, "~/") || strings.HasPrefix(path, "~\\") {
		if home, err := os.UserHomeDir(); err == nil {
			path = home + path[1:]
		}
	}
	path = os.ExpandEnv(path)
	if runtime.GOOS == "windows" {
		path = winEnvRe.ReplaceAllStringFunc(path, func(m string) string {
			name := m[1 : len(m)-1]
			if v, ok := os.LookupEnv(name); ok {
				return v
			}
			return m
		})
	}
	return filepath.Clean(path)
}
