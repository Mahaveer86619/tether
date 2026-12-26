package hub

import (
	"bytes"
	"context"
	"encoding/json"
	"fmt"
	"io"
	"net/http"
	"strconv"
	"strings"
	"time"
)

// The hub's own small GitHub client. The token lives here and nowhere else:
// a session that triages issues calls the hub's tools, so the token is never
// in a model's context and cannot leave with a transcript.

const (
	ghAPI        = "https://api.github.com"
	ghTimeout    = 30 * time.Second
	ghPerPage    = 100
	ghMaxPages   = 5
	ghBodyInList = 1200
)

type ghIssue struct {
	Number    int    `json:"number"`
	Title     string `json:"title"`
	Body      string `json:"body"`
	State     string `json:"state"`
	Comments  int    `json:"comments"`
	HTMLURL   string `json:"html_url"`
	CreatedAt string `json:"created_at"`
	UpdatedAt string `json:"updated_at"`
	User      struct {
		Login string `json:"login"`
	} `json:"user"`
	Labels []struct {
		Name string `json:"name"`
	} `json:"labels"`
	// Set when the "issue" is really a pull request; those are left alone.
	PullRequest *struct{} `json:"pull_request,omitempty"`
}

func (i ghIssue) labelNames() []string {
	out := make([]string, 0, len(i.Labels))
	for _, l := range i.Labels {
		out = append(out, l.Name)
	}
	return out
}

func (i ghIssue) hasLabel(name string) bool {
	for _, l := range i.Labels {
		if strings.EqualFold(l.Name, name) {
			return true
		}
	}
	return false
}

type ghClient struct {
	repo, token string
	// Swapped in tests; defaults to the real API.
	base string
	http *http.Client
}

// github returns a client when the user has set both a repository and a
// token, and nil otherwise. Caller must not hold h.mu.
func (h *Hub) github() *ghClient {
	h.mu.Lock()
	repo, token := h.cfg.FeedbackRepo, h.cfg.FeedbackToken
	base := h.ghBase
	h.mu.Unlock()
	if repo == "" || token == "" {
		return nil
	}
	return &ghClient{repo: repo, token: token, base: firstNonEmpty(base, ghAPI), http: http.DefaultClient}
}

func (g *ghClient) do(ctx context.Context, method, path string, in, out any) error {
	var body io.Reader
	if in != nil {
		b, err := json.Marshal(in)
		if err != nil {
			return err
		}
		body = bytes.NewReader(b)
	}
	req, err := http.NewRequestWithContext(ctx, method, g.base+path, body)
	if err != nil {
		return err
	}
	req.Header.Set("Authorization", "Bearer "+g.token)
	req.Header.Set("Accept", "application/vnd.github+json")
	if in != nil {
		req.Header.Set("Content-Type", "application/json")
	}
	res, err := g.http.Do(req)
	if err != nil {
		return err
	}
	defer res.Body.Close()
	if res.StatusCode >= 300 {
		b, _ := io.ReadAll(io.LimitReader(res.Body, 512))
		return fmt.Errorf("github %s %s: %s: %s", method, path, res.Status, strings.TrimSpace(string(b)))
	}
	if out == nil {
		return nil
	}
	return json.NewDecoder(res.Body).Decode(out)
}

func (g *ghClient) createIssue(ctx context.Context, title, body string, labels []string) (ghIssue, error) {
	var out ghIssue
	err := g.do(ctx, http.MethodPost, "/repos/"+g.repo+"/issues",
		map[string]any{"title": title, "body": body, "labels": labels}, &out)
	return out, err
}

// openIssues lists the repository's open issues, pull requests left out.
func (g *ghClient) openIssues(ctx context.Context) ([]ghIssue, error) {
	var all []ghIssue
	for page := 1; page <= ghMaxPages; page++ {
		var batch []ghIssue
		path := fmt.Sprintf("/repos/%s/issues?state=open&per_page=%d&page=%d", g.repo, ghPerPage, page)
		if err := g.do(ctx, http.MethodGet, path, nil, &batch); err != nil {
			return nil, err
		}
		for _, i := range batch {
			if i.PullRequest == nil {
				all = append(all, i)
			}
		}
		if len(batch) < ghPerPage {
			break
		}
	}
	return all, nil
}

func (g *ghClient) issue(ctx context.Context, number int) (ghIssue, error) {
	var out ghIssue
	err := g.do(ctx, http.MethodGet, "/repos/"+g.repo+"/issues/"+strconv.Itoa(number), nil, &out)
	return out, err
}

func (g *ghClient) comment(ctx context.Context, number int, body string) error {
	return g.do(ctx, http.MethodPost, "/repos/"+g.repo+"/issues/"+strconv.Itoa(number)+"/comments",
		map[string]any{"body": body}, nil)
}

func (g *ghClient) addLabels(ctx context.Context, number int, labels []string) error {
	if len(labels) == 0 {
		return nil
	}
	return g.do(ctx, http.MethodPost, "/repos/"+g.repo+"/issues/"+strconv.Itoa(number)+"/labels",
		map[string]any{"labels": labels}, nil)
}

// closeIssue closes one. reason is "completed" for something that is done and
// "not_planned" for a duplicate or a non-issue, so the tracker reads honestly.
func (g *ghClient) closeIssue(ctx context.Context, number int, reason string) error {
	return g.do(ctx, http.MethodPatch, "/repos/"+g.repo+"/issues/"+strconv.Itoa(number),
		map[string]any{"state": "closed", "state_reason": reason}, nil)
}

func ghContext() (context.Context, context.CancelFunc) {
	return context.WithTimeout(context.Background(), ghTimeout)
}
