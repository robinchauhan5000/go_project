package utils

import (
	"context"

	"go.uber.org/zap"
)

var log *zap.Logger

func Init() {
	var err error
	log, err = zap.NewProduction() // JSON, optimized
	if err != nil {
		panic(err)
	}
}

func Logger() *zap.Logger {
	return log
}

func LogInfo(ctx context.Context, msg string, fields ...zap.Field) {
	log.Info(msg, append([]zap.Field{zap.String("transaction-id", GetTransactionID(ctx))}, fields...)...)
}

func LogError(ctx context.Context, msg string, fields ...zap.Field) {
	log.Error(msg, append([]zap.Field{zap.String("transaction-id", GetTransactionID(ctx))}, fields...)...)
}

func LogWarn(ctx context.Context, msg string, fields ...zap.Field) {
	log.Warn(msg, append([]zap.Field{zap.String("transaction-id", GetTransactionID(ctx))}, fields...)...)
}