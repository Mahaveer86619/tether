package jobs

import (
	"context"
	"fmt"
	"os"
	"path/filepath"
	"runtime"
	"strings"
	"testing"
	"time"
)

// echoCmd and friends keep these tests on the shell of the machine they run
// on, so they say something about Windows as well as Linux.
func echoCmd(text string) string {
	if runtime.GOOS == "windows" {
		return "echo " + text
	}
	return "printf '%s\\n' " + text
}

func sleepCmd(seconds int) string {
	if runtime.GOOS == "windows" {
		return fmt.Sprintf("ping -n %d 127.0.0.1 > nul", seconds+1)
	}
	return fmt.Sprintf("sleep %d", seconds)
}

func failCmd() string {
	if runtime.GOOS == "windows" {
		return "exit /b 3"
	}
	return "exit 3"
}

func run(t *testing.T, spec ExecSpec) ExecResult {
	t.Helper()
	if spec.Cwd == "" {
		spec.Cwd = t.TempDir()
	}
	return Run(context.Background(), spec)
}

func TestRunGivesBackAnExitCodeAndBothStreamsApart(t *testing.T) {
	out := "to-stdout"
	cmd := echoCmd(out)
	if runtime.GOOS == "windows" {
		cmd += " & echo to-stderr 1>&2"
	} else {
		cmd += "; printf '%s\\n' to-stderr 1>&2"
	}
	res := run(t, ExecSpec{Steps: []string{cmd}})
	if res.ExitCode != 0 {
		t.Fatalf("exit code %d, want 0 (%s)", res.ExitCode, res.Err)
	}
	if !strings.Contains(res.Stdout, out) {
		t.Errorf("stdout %q does not hold %q", res.Stdout, out)
	}
	if !strings.Contains(res.Stderr, "to-stderr") {
		t.Errorf("stderr %q does not hold the error line", res.Stderr)
	}
	if strings.Contains(res.Stdout, "to-stderr") {
		t.Errorf("stderr leaked into stdout: %q", res.Stdout)
	}
	if res.Truncated || res.TimedOut {
		t.Errorf("a short command should be neither truncated nor timed out: %+v", res)
	}
}

func TestOutputOverTheCapIsCutAndSaidToBeCut(t *testing.T) {
	// A hundred lines of output against a cap of a few dozen bytes.
	cmd := "for i in $(seq 1 100); do printf 'aaaaaaaaaaaaaaaaaaaa\\n'; done"
	if runtime.GOOS == "windows" {
		cmd = `for /l %i in (1,1,100) do @echo aaaaaaaaaaaaaaaaaaaa`
	}
	res := run(t, ExecSpec{Steps: []string{cmd}, MaxBytes: 64})
	if !res.Truncated {
		t.Fatalf("output of %d bytes against a 64 byte cap was not flagged truncated", len(res.Stdout))
	}
	if len(res.Stdout) > 64 {
		t.Errorf("kept %d bytes, more than the 64 byte cap", len(res.Stdout))
	}
	if !strings.Contains(res.Stdout, "aaaa") {
		t.Errorf("what was kept should still be the output, got %q", res.Stdout)
	}
}

func TestACommandThatOutlastsItsTimeoutIsKilledAndSaysSo(t *testing.T) {
	start := time.Now()
	res := run(t, ExecSpec{Steps: []string{sleepCmd(30)}, Timeout: 2 * time.Second})
	took := time.Since(start)
	if !res.TimedOut {
		t.Fatalf("a 30 second command under a 2 second timeout was not flagged timed out: %+v", res)
	}
	if res.ExitCode == 0 {
		t.Errorf("a killed command must not report success, got exit code 0")
	}
	if !strings.Contains(res.Err, "timeout") {
		t.Errorf("the result should say the command was killed, got %q", res.Err)
	}
	if took > 20*time.Second {
		t.Errorf("the kill took %s; it should return near the timeout", took)
	}
}

func TestTheRestOfTheStepsAreSkippedOnceOneFailsUnlessToldOtherwise(t *testing.T) {
	steps := []string{echoCmd("one"), failCmd(), echoCmd("three")}
	res := run(t, ExecSpec{Steps: steps})
	if len(res.Steps) != 3 {
		t.Fatalf("%d step results, want 3", len(res.Steps))
	}
	if res.Steps[1].ExitCode != 3 {
		t.Errorf("the failing step reports exit code %d, want 3", res.Steps[1].ExitCode)
	}
	if !res.Steps[2].Skipped {
		t.Errorf("the step after a failure should be skipped, got %+v", res.Steps[2])
	}
	if res.ExitCode != 3 {
		t.Errorf("a run whose middle step failed reports exit code %d, want 3", res.ExitCode)
	}
	if strings.Contains(res.Stdout, "three") {
		t.Errorf("a skipped step must not produce output: %q", res.Stdout)
	}

	res = run(t, ExecSpec{Steps: steps, ContinueOnError: true})
	if res.Steps[2].Skipped {
		t.Errorf("continue_on_error should run the last step")
	}
	if !strings.Contains(res.Stdout, "three") {
		t.Errorf("stdout %q should hold the last step's output", res.Stdout)
	}
	if res.ExitCode != 3 {
		t.Errorf("a run with a failed step reports exit code %d even when it continued, want 3", res.ExitCode)
	}
}

func TestSecretsReachTheCommandAsEnvironmentVariables(t *testing.T) {
	cmd := "printf '%s\\n' \"$API_TOKEN\""
	if runtime.GOOS == "windows" {
		cmd = "echo %API_TOKEN%"
	}
	res := run(t, ExecSpec{Steps: []string{cmd}, Secret: map[string]string{"API_TOKEN": "sk-live-abcdef"}})
	if !strings.Contains(res.Stdout, "sk-live-abcdef") {
		t.Fatalf("the command should see the secret in its environment, got %q", res.Stdout)
	}
}

func TestRunRefusesAFolderThatIsNotThere(t *testing.T) {
	res := Run(context.Background(), ExecSpec{Cwd: filepath.Join(t.TempDir(), "nope"), Steps: []string{echoCmd("hi")}})
	if res.ExitCode == 0 || res.Err == "" {
		t.Fatalf("a missing folder should fail with a reason, got %+v", res)
	}
}

func TestStdinReachesTheCommand(t *testing.T) {
	cmd := "cat"
	if runtime.GOOS == "windows" {
		cmd = "findstr ."
	}
	res := run(t, ExecSpec{Steps: []string{cmd}, Stdin: "fed in\n"})
	if !strings.Contains(res.Stdout, "fed in") {
		t.Fatalf("stdout %q should hold what was fed in", res.Stdout)
	}
}

func TestPageReadsTheHeadTheTailAWindowAndWhatMatches(t *testing.T) {
	dir := t.TempDir()
	path := filepath.Join(dir, "output.log")
	var b strings.Builder
	for i := 1; i <= 50; i++ {
		fmt.Fprintf(&b, "line %d\n", i)
		if i%10 == 0 {
			b.WriteString("ERROR something went wrong\n")
		}
	}
	if err := os.WriteFile(path, []byte(b.String()), 0o600); err != nil {
		t.Fatal(err)
	}

	head := PageFile(path, LogQuery{Head: 3})
	if len(head.Lines) != 3 || head.Lines[0] != "line 1" {
		t.Errorf("head: %v", head.Lines)
	}
	if head.TotalLines != 55 {
		t.Errorf("head counted %d lines, want 55", head.TotalLines)
	}
	if !head.Truncated {
		t.Errorf("a head of 3 out of 55 lines should be flagged truncated")
	}

	tail := PageFile(path, LogQuery{Tail: 2})
	if len(tail.Lines) != 2 || tail.Lines[0] != "line 50" {
		t.Errorf("tail: %v", tail.Lines)
	}

	win := PageFile(path, LogQuery{Offset: 10, Limit: 2})
	if len(win.Lines) != 2 || win.Lines[0] != "ERROR something went wrong" || win.FirstLine != 11 {
		t.Errorf("window: %v first line %d", win.Lines, win.FirstLine)
	}

	m := PageFile(path, LogQuery{Match: "^ERROR"})
	if m.Matched != 5 || len(m.Lines) != 5 {
		t.Errorf("match: %d matched, %d lines", m.Matched, len(m.Lines))
	}
	if m.TotalLines != 55 {
		t.Errorf("match counted %d lines of the file, want 55", m.TotalLines)
	}
}

func TestSinceOffsetFollowsALogWithoutRereadingIt(t *testing.T) {
	path := filepath.Join(t.TempDir(), "output.log")
	if err := os.WriteFile(path, []byte("first\nsecond\n"), 0o600); err != nil {
		t.Fatal(err)
	}
	one := PageFile(path, LogQuery{})
	if len(one.Lines) != 2 {
		t.Fatalf("first page: %v", one.Lines)
	}
	f, err := os.OpenFile(path, os.O_APPEND|os.O_WRONLY, 0o600)
	if err != nil {
		t.Fatal(err)
	}
	f.WriteString("third\n")
	f.Close()

	two := PageFile(path, LogQuery{SinceOffset: one.NextOffset})
	if len(two.Lines) != 1 || two.Lines[0] != "third" {
		t.Fatalf("following from offset %d gave %v, want only the new line", one.NextOffset, two.Lines)
	}
	if two.NextOffset <= one.NextOffset {
		t.Errorf("next offset did not move: %d then %d", one.NextOffset, two.NextOffset)
	}
}

func TestAPageOfAMissingLogIsEmptyRatherThanAnError(t *testing.T) {
	page := PageFile(filepath.Join(t.TempDir(), "none.log"), LogQuery{})
	if page.Err != "" || len(page.Lines) != 0 {
		t.Fatalf("want an empty page, got %+v", page)
	}
}

func TestAMatchThatIsNotARegularExpressionIsSaidToBeOne(t *testing.T) {
	path := filepath.Join(t.TempDir(), "output.log")
	os.WriteFile(path, []byte("x\n"), 0o600)
	if page := PageFile(path, LogQuery{Match: "("}); page.Err == "" {
		t.Fatal("a broken regular expression should be reported")
	}
}
