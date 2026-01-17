-- name: CreateUser :one
INSERT INTO users (first_name, last_name, email, password, user_type)
VALUES ($1, $2, $3, $4, $5)
RETURNING id, first_name, last_name, email, user_type, created_at, updated_at;

-- name: GetUserByID :one
SELECT id, first_name, last_name, email, user_type, created_at, updated_at 
FROM users 
WHERE id = $1;

-- name: GetUserByEmail :one
SELECT id, first_name, last_name, email, user_type, created_at, updated_at 
FROM users 
WHERE email = $1;

-- name: GetUserByUsername :one
SELECT u.id, u.first_name, u.last_name, u.email, u.user_type, u.created_at, u.updated_at
FROM users u 
WHERE u.first_name = $1 AND u.last_name = $2;

-- name: ListUsers :many
SELECT id, first_name, last_name, email, user_type, created_at, updated_at 
FROM users 
ORDER BY created_at DESC;

-- name: ListUsersByType :many
SELECT id, first_name, last_name, email, user_type, created_at, updated_at 
FROM users 
WHERE user_type = $1 
ORDER BY created_at DESC;

-- name: UpdateUser :one
UPDATE users 
SET first_name = $2, 
    last_name = $3, 
    email = $4, 
    user_type = $5, 
    updated_at = CURRENT_TIMESTAMP
WHERE id = $1
RETURNING id, first_name, last_name, email, user_type, created_at, updated_at;

-- name: UpdateUserPassword :exec
UPDATE users 
SET password = $2, updated_at = CURRENT_TIMESTAMP
WHERE id = $1;

-- name: DeleteUser :exec
DELETE FROM users WHERE id = $1;

-- name: UserExistsByEmail :one
SELECT EXISTS(SELECT 1 FROM users WHERE email = $1);

-- name: CountUsers :one
SELECT COUNT(*) FROM users;

-- name: CountUsersByType :one
SELECT COUNT(*) FROM users WHERE user_type = $1;
