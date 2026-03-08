package main

import (
	"fmt"
	"log"
	"os"
	"time"

	"github.com/gin-contrib/cors"
	"github.com/gin-gonic/gin"
	"github.com/joho/godotenv"
	"github.com/robinchauhan5000/admin_management.git/internals/config"
	"github.com/robinchauhan5000/admin_management.git/internals/middleware"
	"github.com/robinchauhan5000/admin_management.git/internals/types"
	"github.com/robinchauhan5000/admin_management.git/internals/utils"
	"go.uber.org/zap"
)

func main() {

	err := godotenv.Load()
	if err != nil {
		log.Fatal("Error loading .env file: ", err)
	}

	appName := os.Getenv("APP_NAME")
	if appName == "" {
		log.Fatal("APP_NAME is required")
	}

	utils.SetAppPrefix(appName)
	utils.Init()

	if err := config.Connect(); err != nil {
		log.Fatal("Failed to connect to database: ", err)
	}
	defer config.Close()

	// default app
	r := gin.Default()

	//injection transaction id to the request
	r.Use(middleware.TransactionMiddleware())

	r.Use(cors.New(cors.Config{
		AllowOrigins:     []string{fmt.Sprintf("http://localhost:%s", os.Getenv("PORT"))},
		AllowMethods:     []string{"GET", "POST", "PUT", "DELETE"},
		AllowCredentials: true,
		MaxAge:           12 * time.Hour,
	}))

	// health check
	r.GET("/health", func(c *gin.Context) {
		response := types.SuccessWithoutDataResponse("Health check successful")

		utils.LogInfo(c.Request.Context(), "Health check successful", zap.Any("response", response))
		c.JSON(response.Status, response)
	})

	

	if err := r.Run(fmt.Sprintf(":%s", os.Getenv("PORT"))); err != nil {
		log.Fatal("Failed to start server:", err)
	}

}
