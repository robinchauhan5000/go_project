package routes

import (
	"github.com/gin-gonic/gin"
	"github.com/robinchauhan5000/admin_management.git/internals/types"
)

func RegisterRoutes(r *gin.Engine) {

	v1 := r.Group("/v1")
	{
		v1.GET("/health", func(c *gin.Context) {
			response := types.SuccessWithoutDataResponse("Health check successful")
			c.JSON(response.Status, response)
		})
	}
}
