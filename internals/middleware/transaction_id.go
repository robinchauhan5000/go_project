package middleware

import (
	"github.com/gin-gonic/gin"
	"github.com/robinchauhan5000/admin_management.git/internals/utils"
)

func TransactionMiddleware() gin.HandlerFunc {
	return func(c *gin.Context) {

		// Get base context from request
		ctx := c.Request.Context()

		// Ensure transaction ID
		ctx, txnID := utils.GenerateTransactionID(ctx)

		// Replace request context
		c.Request = c.Request.WithContext(ctx)

		// Return to client
		c.Writer.Header().Set("transaction-id", txnID)

		// Continue request chain
		c.Next()
	}
}
