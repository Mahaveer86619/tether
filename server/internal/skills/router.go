package skills

import (
	"math"
	"sort"
)

// Match is a skill that seems to fit a request.
type Match struct {
	Skill Skill
	Score float64
}

// Router scoring: how much of the request's meaning a skill covers. Each
// word of the request is weighted by how rare it is across the skills, so
// "build" counts for little and "goldfish" counts for a lot, and the score
// is the share of that weight the skill accounts for. No model, nothing
// leaves the hub.
//
// It is deliberately not a cosine against the whole skill text. Dividing by
// the document's length rewards a terse skill over a thorough one, and a
// skill's description is a list of the situations it is for: a long one
// covers more requests, not fewer. A pack's 700-word trigger list would
// lose every time to a one-line recipe that happened to share a word.
// A skill is offered on the evidence for it, not on the share of the
// sentence it covers. The two order skills identically — the request's
// total weight is the same for every skill — but a share would make the
// cut-off depend on how many words the user happened to type that appear
// nowhere in the library. "Summarise yesterday's standup notes" matches
// the standup skill on the only word that could ever have identified it.
//
// Evidence is measured in units of "the rarest a word can be here", so the
// bar means the same thing for a user with six learned skills and for one
// with six packs installed. Counting raw weight instead would offer
// nothing at all to a small library, where no word can be rare enough.
//
// routerMinEvidence of half is about one word only a handful of skills use,
// matched squarely, or two ordinary words at once. Tuned against the real
// library: below this a single incidental word starts offering a Workspace
// recipe to "restart the postgres container".
const (
	routerMinEvidence = 0.5
	// How fast a repeated word stops adding to the score. Saying "design"
	// four times does not make a skill four times the answer.
	routerSaturation = 1.6
)

// Rank returns up to k skills that fit the request best, best first, and
// none for a request that shares no meaningful words with any.
func Rank(request string, list []Skill, k int) []Match {
	req := tokens(request)
	if len(req) == 0 || len(list) == 0 || k <= 0 {
		return nil
	}
	docs := make([]map[string]float64, len(list))
	df := map[string]int{}
	for i, s := range list {
		docs[i] = map[string]float64{}
		for _, w := range tokens(s.Name + " " + s.Description + " " + s.Description + " " + s.Source) {
			docs[i][w]++
		}
		for w := range docs[i] {
			df[w]++
		}
	}
	// Rarity in 0..1: 1 for a word only this skill uses, near 0 for one
	// every skill uses. There is no penalty for a long description: a
	// skill's description is a list of the situations it is for, so a long
	// one covers more requests, not fewer, and dividing by its length is
	// what made a pack's thorough trigger list lose to any one-line recipe
	// that happened to share a word.
	maxIDF := math.Log(1+float64(len(list))) + 1
	rarity := func(w string) float64 {
		return (math.Log(1+float64(len(list))/float64(1+df[w])) + 1) / maxIDF
	}

	// The request's words, and the most any skill could score on them.
	// Words in no skill at all are dropped: they cannot tell two skills
	// apart, so counting them would only punish a wordy request.
	q := map[string]bool{}
	var want float64
	for _, w := range req {
		if !q[w] && df[w] > 0 {
			q[w] = true
			want += rarity(w)
		}
	}
	if want == 0 {
		return nil
	}

	var out []Match
	for i, s := range list {
		var got float64
		for w := range q {
			f, ok := docs[i][w]
			if !ok {
				continue
			}
			got += rarity(w) * f / (f + routerSaturation)
		}
		if got >= routerMinEvidence {
			out = append(out, Match{Skill: s, Score: got / want})
		}
	}
	sort.SliceStable(out, func(a, b int) bool { return out[a].Score > out[b].Score })
	if len(out) > k {
		out = out[:k]
	}
	return out
}
