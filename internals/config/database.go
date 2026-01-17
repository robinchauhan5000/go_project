package config

import (
    "context"
    "database/sql"
    "fmt"
    "os"
    "sync"
    "time"
)

var (
    dbInstance *sql.DB
    once       sync.Once
    initErr    error
    mu         sync.RWMutex
)

// ✅ No changes needed - works perfectly
func GetDB() *sql.DB {
    mu.RLock()
    defer mu.RUnlock()
    return dbInstance
}

func Connect() error {
    once.Do(func() {
        connectionString := os.Getenv("DATABASE_URL")
        if connectionString == "" {
            connectionString = os.Getenv("DB_HOST")
        }

        if connectionString == "" {
            initErr = fmt.Errorf("database connection string is not set")
            return
        }

        // ✅ Calls updated postgres.go
        pg := &Postgres{ConnectionString: connectionString}
        db, err := pg.connect()
        if err != nil {
            initErr = fmt.Errorf("failed to connect: %w", err)
            return
        }

        mu.Lock()
        dbInstance = db
        mu.Unlock()
    })
    return initErr
}

func Close() error {
    mu.Lock()
    defer mu.Unlock()
    
    if dbInstance == nil {
        return nil
    }
    
    if err := dbInstance.Close(); err != nil {
        return fmt.Errorf("close failed: %w", err)
    }
    
    dbInstance = nil
    return nil
}

func Ping() error {
    mu.RLock()
    db := dbInstance
    mu.RUnlock()
    
    if db == nil {
        return fmt.Errorf("database not initialized")
    }
    
    ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
    defer cancel()
    
    return db.PingContext(ctx)
}
