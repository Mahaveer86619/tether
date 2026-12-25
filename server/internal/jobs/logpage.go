package jobs

import (
	"bufio"
	"io"
	"os"
	"regexp"
	"strings"
)

// Paging and filtering a job's whole log file. The hub keeps only a tail of
// each log in memory; this reads the file on the device, so the first lines
// of a long run, or the few lines of a 50 MB build log that matter, can be
// had without shipping the rest.

const (
	// Longest single line the scanner will take whole.
	logScanMax = 1 << 20
	// Default and largest number of lines one page carries.
	DefaultPageLines = 200
	MaxPageLines     = 2000
	DefaultPageBytes = 128 << 10
)

type LogQuery struct {
	// Exactly one of these chooses the page: Head takes the first lines,
	// Tail the last, Offset+Limit a window from the start, SinceOffset
	// everything written past a byte offset.
	Head        int
	Tail        int
	Offset      int
	Limit       int
	SinceOffset int64
	// Only lines matching this regular expression, applied before paging.
	Match    string
	MaxBytes int64
}

type LogPage struct {
	Lines []string
	// The 1-based line Lines[0] is, counting matching lines from the start.
	FirstLine int
	// Lines in the file, before the match filter.
	TotalLines int
	// Just past what was read, for the next SinceOffset.
	NextOffset int64
	Truncated  bool
	// How many lines matched, when Match was given.
	Matched int
	Err     string
}

// Page reads part of a job's log. A log that has rotated keeps only its
// newest half; what was dropped is gone from both this and Tail.
func (s *Supervisor) Page(id string, q LogQuery) LogPage {
	return PageFile(s.LogPath(id), q)
}

func PageFile(path string, q LogQuery) LogPage {
	page := LogPage{}
	var re *regexp.Regexp
	if q.Match != "" {
		r, err := regexp.Compile(q.Match)
		if err != nil {
			page.Err = "match is not a regular expression: " + err.Error()
			return page
		}
		re = r
	}
	limit := q.Limit
	switch {
	case q.Head > 0:
		limit = q.Head
	case q.Tail > 0:
		limit = q.Tail
	case limit <= 0:
		limit = DefaultPageLines
	}
	limit = min(limit, MaxPageLines)
	maxBytes := q.MaxBytes
	if maxBytes <= 0 {
		maxBytes = DefaultPageBytes
	}

	f, err := os.Open(path)
	if err != nil {
		if os.IsNotExist(err) {
			return page
		}
		page.Err = err.Error()
		return page
	}
	defer f.Close()
	start := int64(0)
	if q.SinceOffset > 0 {
		st, err := f.Stat()
		if err != nil {
			page.Err = err.Error()
			return page
		}
		// A rotated log is shorter than the caller's offset: start over.
		if q.SinceOffset <= st.Size() {
			start = q.SinceOffset
		}
		if _, err := f.Seek(start, io.SeekStart); err != nil {
			page.Err = err.Error()
			return page
		}
	}

	sc := bufio.NewScanner(f)
	sc.Buffer(make([]byte, 0, 64<<10), logScanMax)
	read := start
	skip := max(0, q.Offset)
	var kept []string
	bytesKept, keptEnd := int64(0), start
	for sc.Scan() {
		line := strings.TrimSuffix(sc.Text(), "\r")
		read += int64(len(sc.Bytes())) + 1
		page.TotalLines++
		if re != nil && !re.MatchString(line) {
			continue
		}
		page.Matched++
		if skip > 0 {
			skip--
			continue
		}
		if q.Tail > 0 {
			kept = append(kept, line)
			if len(kept) > limit {
				bytesKept -= int64(len(kept[0])) + 1
				kept = kept[1:]
			}
			bytesKept += int64(len(line)) + 1
			for len(kept) > 1 && bytesKept > maxBytes {
				bytesKept -= int64(len(kept[0])) + 1
				kept = kept[1:]
				page.Truncated = true
			}
			continue
		}
		if len(kept) >= limit || bytesKept+int64(len(line))+1 > maxBytes && len(kept) > 0 {
			// The rest is still read, so the counts are the file's.
			page.Truncated = true
			continue
		}
		kept = append(kept, line)
		bytesKept += int64(len(line)) + 1
		keptEnd = read
	}
	if err := sc.Err(); err != nil {
		page.Err = err.Error()
	}
	page.Lines = kept
	// A follower continues where the page ends, not past what it never saw.
	page.NextOffset = read
	if page.Truncated && q.Tail <= 0 {
		page.NextOffset = keptEnd
	}
	page.FirstLine = firstLineOf(q)
	if q.Tail > 0 {
		page.FirstLine = max(1, page.Matched-len(kept)+1)
	}
	return page
}

func firstLineOf(q LogQuery) int { return max(0, q.Offset) + 1 }
