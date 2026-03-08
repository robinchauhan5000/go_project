-- RBAC + Users Schema
CREATE TYPE user_type AS ENUM ('USER', 'ADMIN', 'TEACHER', 'FINANCE');

-- Users table (core)
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) UNIQUE NOT NULL,
    last_name VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    user_type user_type NOT NULL DEFAULT 'USER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_type) REFERENCES roles(name)
);
