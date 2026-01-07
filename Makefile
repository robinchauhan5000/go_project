# Variables
BINARY_NAME=myapp
GO=go
PORT=8080
SRC_DIR=./cmd/api
MAIN_FILE=$(SRC_DIR)/main.go

# Default target
.PHONY: all
all: tidy build run

# Install dependencies
.PHONY: tidy
tidy:
	$(GO) mod tidy

# Build the binary
.PHONY: build
build:
	$(GO) build -o $(BINARY_NAME) $(MAIN_FILE)

# Run the application
.PHONY: run
run: build
	./$(BINARY_NAME) --port $(PORT)

# Run the application with hot-reload using air
.PHONY: dev
dev:
	air -c .air.toml

# Run tests
.PHONY: test
test:
	$(GO) test -v ./...

# Clean up generated files
.PHONY: clean
clean:
	rm -f $(BINARY_NAME)
	$(GO) clean

# Install air for hot-reloading
.PHONY: install-air
install-air:
	$(GO) install github.com/air-verse/air@latest

# Format code
.PHONY: fmt
fmt:
	$(GO) fmt ./...

# Run linter (requires golangci-lint)
.PHONY: lint
lint:
	golangci-lint run

# Help command to display available targets
.PHONY: help
help:
	@echo "Available commands:"
	@echo "  make all        - Run tidy, build, and run"
	@echo "  make tidy       - Install and clean dependencies"
	@echo "  make build      - Build the binary"
	@echo "  make run        - Run the application"
	@echo "  make dev        - Run with hot-reload using air"
	@echo "  make test       - Run tests"
	@echo "  make clean      - Remove generated files"
	@echo "  make install-air - Install air for hot-reloading"
	@echo "  make fmt        - Format Go code"
	@echo "  make lint       - Run linter"
	@echo "  make help       - Show this help message"