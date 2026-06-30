package domain

import "time"

type URL struct {
	ID          int64
	OriginalURL string
	ShortHash   string
	CreatedAt   time.Time
}
