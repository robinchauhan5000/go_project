 -- queries.sql
-- name: GetRolePermissions :one
SELECT p.name, p.resource 
FROM role_permissions rp 
JOIN permissions p ON rp.permission_id = p.id
WHERE rp.role_name = $1;

-- name: HasPermission :one
SELECT EXISTS (
    SELECT 1 FROM role_permissions rp
    JOIN permissions p ON rp.permission_id = p.id
    WHERE rp.role_name = $1 AND p.name = $2
);

-- name: CreatePermission :one
INSERT INTO permissions (name, description, resource)
VALUES ($1, $2, $3)
RETURNING id;
