package config

import (
    "context"
    "database/sql"
    "fmt"
    "time"
    
    "github.com/jackc/pgx/v5/pgxpool"
    "github.com/jackc/pgx/v5/stdlib"  // ✅ Contains OpenDBFromPool
)

const (
    defaultMaxConns     = 25
    defaultMinConns     = 5
    connMaxLifetime     = 5 * time.Minute
    connMaxIdleTime     = 10 * time.Minute
    pingTimeout         = 5 * time.Second
)

type Postgres struct {
    ConnectionString string
}

func (d *Postgres) connect() (*sql.DB, error) {
    if d.ConnectionString == "" {
        return nil, fmt.Errorf("connection string cannot be empty")
    }

    ctx := context.Background()
    
    // ✅ 1. Parse config
    poolConfig, err := pgxpool.ParseConfig(d.ConnectionString)
    if err != nil {
        return nil, fmt.Errorf("parse config: %w", err)
    }

    // ✅ 2. Production settings
    poolConfig.MaxConns = defaultMaxConns
    poolConfig.MinConns = defaultMinConns
    poolConfig.MaxConnLifetime = connMaxLifetime
    poolConfig.MaxConnIdleTime = connMaxIdleTime

    // ✅ 3. Create pgxpool
    pool, err := pgxpool.NewWithConfig(ctx, poolConfig)
    if err != nil {
        return nil, fmt.Errorf("pgxpool create: %w", err)
    }

    // ✅ 4. Ping pool
    if err := pool.Ping(ctx); err != nil {
        pool.Close()
        return nil, fmt.Errorf("pool ping: %w", err)
    }

    // ✅ 5. CORRECT FUNCTION NAME: OpenDBFromPool(pool)
    db := stdlib.OpenDBFromPool(pool)
    
    return db, nil
}
