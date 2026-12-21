package store

import (
	"database/sql"
	"errors"
)

// Notification is something the owner is told about.
type Notification struct {
	ID      int64  `json:"id"`
	AtMs    int64  `json:"at"`
	Kind    string `json:"kind"`
	Title   string `json:"title"`
	Body    string `json:"body"`
	Chat    string `json:"chat,omitempty"`
	Session string `json:"session,omitempty"`
	// How many like it this one replaced, itself included; 1 for a single one.
	Count int `json:"count,omitempty"`
	// Who it is for.
	User string `json:"-"`
}

// AddNotification stores n and returns its id, keeping only the newest keep.
func (s *Store) AddNotification(n Notification, keep int) (int64, error) {
	if n.Count < 1 {
		n.Count = 1
	}
	res, err := s.db.Exec(`INSERT INTO notifications (at_ms, kind, title, body, chat, session, user, count) VALUES (?, ?, ?, ?, ?, ?, ?, ?)`,
		n.AtMs, n.Kind, n.Title, n.Body, n.Chat, n.Session, n.User, n.Count)
	if err != nil {
		return 0, err
	}
	id, err := res.LastInsertId()
	if err != nil {
		return 0, err
	}
	_, err = s.db.Exec(`DELETE FROM notifications WHERE id <= ?`, id-int64(keep))
	return id, err
}

// TakeRecentNotification removes the newest notification of kind for chat that
// is newer than sinceMs, and returns how many it stood for (0 when there is
// none). The caller adds its replacement, which then carries the count and
// gets a new id, so a poller that has seen the old one is told again.
func (s *Store) TakeRecentNotification(chat, kind string, sinceMs int64) (int, error) {
	var id int64
	var count int
	err := s.db.QueryRow(`SELECT id, count FROM notifications WHERE chat = ? AND kind = ? AND at_ms >= ? ORDER BY id DESC LIMIT 1`,
		chat, kind, sinceMs).Scan(&id, &count)
	if errors.Is(err, sql.ErrNoRows) {
		return 0, nil
	}
	if err != nil {
		return 0, err
	}
	_, err = s.db.Exec(`DELETE FROM notifications WHERE id = ?`, id)
	return count, err
}

// NotificationsAfter lists a user's notifications newer than id, oldest
// first; user "" lists everyone's.
func (s *Store) NotificationsAfter(user string, id int64, limit int) ([]Notification, error) {
	rows, err := s.db.Query(`SELECT id, at_ms, kind, title, body, chat, session, user, count FROM notifications
		WHERE id > ? AND (? = '' OR user = ?) ORDER BY id LIMIT ?`, id, user, user, limit)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	out := []Notification{}
	for rows.Next() {
		var n Notification
		if err := rows.Scan(&n.ID, &n.AtMs, &n.Kind, &n.Title, &n.Body, &n.Chat, &n.Session, &n.User, &n.Count); err != nil {
			return nil, err
		}
		out = append(out, n)
	}
	return out, rows.Err()
}

// LastNotificationID is the newest notification's id, 0 when there are none.
func (s *Store) LastNotificationID() (int64, error) {
	var id int64
	err := s.db.QueryRow(`SELECT COALESCE(MAX(id), 0) FROM notifications`).Scan(&id)
	return id, err
}
