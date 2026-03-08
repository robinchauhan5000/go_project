package utils

import (
	"context"
	"fmt"

	"github.com/google/uuid"
)

type contextKey struct{}

var key = contextKey{}
var appPrefix string

func SetAppPrefix(prefix string) {
	appPrefix = prefix
}

func GenerateTransactionID(ctx context.Context) (context.Context, string) {
	if id, ok := ctx.Value(key).(string); ok && id != "" {
		return ctx, id
	}

	newID := uuid.New().String()

	if appPrefix != "" {
		newID = fmt.Sprintf("%s-%s", appPrefix, newID)
	}

	ctx = context.WithValue(ctx, key, newID)
	return ctx, newID
}

func GetTransactionID(ctx context.Context) string {
	if id, ok := ctx.Value(key).(string); ok {
		return id
	}
	return ""
}