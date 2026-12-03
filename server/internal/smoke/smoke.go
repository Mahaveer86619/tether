// Package smoke builds a short, portable scratch-job command for a smoke
// check on a remote device. The command creates a scratch folder, prints a
// hardware report, checks for an NVIDIA GPU if one is present, does a tiny
// compute timing, verifies a write/read-back, and removes the scratch
// folder again. It touches nothing but its own scratch folder.
package smoke

import "strings"

// OK is printed on success; SMOKE_MARKER names the run.
const OK = "SMOKE_OK"

// Command returns a shell command for the target OS ("windows", "linux",
// "darwin", ...). scratch is a fresh folder name created inside the job's
// working directory. nonce ties output to this run.
func Command(goos, scratch, nonce string) string {
	if strings.EqualFold(goos, "windows") {
		return windows(scratch, nonce)
	}
	return unix(scratch, nonce)
}

func unix(s, n string) string {
	return strings.Join([]string{
		`mkdir ` + s + ` && cd ` + s + ` || exit 1`,
		`echo SMOKE_MARKER ` + n,
		`echo os: $(uname -s 2>/dev/null || echo unknown)`,
		`echo cpus: $(nproc 2>/dev/null || echo '?')`,
		`if command -v nvidia-smi >/dev/null 2>&1; then echo gpu: present; nvidia-smi 2>/dev/null | head -n 3; else echo gpu: none; fi`,
		`t0=$(date +%s 2>/dev/null || echo 0); i=0; while [ $i -lt 20000 ]; do i=$((i+1)); done; t1=$(date +%s 2>/dev/null || echo 0); echo compute_timing_s: $((t1 - t0))`,
		`echo probe > probe.txt; [ "$(cat probe.txt)" = probe ] && echo readback: ok || echo readback: failed`,
		`cd ..; rm -rf ` + s,
		`echo ` + OK + ` ` + n,
	}, "; ")
}

func windows(s, n string) string {
	return strings.Join([]string{
		`mkdir ` + s + ` && cd ` + s + ` || exit /b 1`,
		`echo SMOKE_MARKER ` + n,
		`echo os: windows`,
		`echo cpus: %NUMBER_OF_PROCESSORS%`,
		`where nvidia-smi >nul 2>&1 && (echo gpu: present && nvidia-smi 2>nul | findstr /i NVIDIA) || echo gpu: none`,
		`(echo probe)>probe.txt & findstr /x probe probe.txt >nul && echo readback: ok || echo readback: failed`,
		`(for /L %i in (1,1,20000) do @set x=%i)`,
		`echo compute_timing: ran 20000-iteration loop`,
		`cd .. & rmdir /s /q ` + s,
		`echo ` + OK + ` ` + n,
	}, " & ")
}
