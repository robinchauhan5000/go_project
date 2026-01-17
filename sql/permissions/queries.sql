-- name: CreatePermission :one
INSERT INTO permissions (name, description, resource)
VALUES ($1, $2, $3)
RETURNING id, name, description, resource;

-- name: GetPermissionByID :one
SELECT id, name, description, resource 
FROM permissions 
WHERE id = $1;

-- name: GetPermissionByName :one
SELECT id, name, description, resource 
FROM permissions 
WHERE name = $1;

-- name: ListPermissions :many
SELECT id, name, description, resource 
FROM permissions 
ORDER BY name;

-- name: ListPermissionsByResource :many
SELECT id, name, description, resource 
FROM permissions 
WHERE resource = $1 
ORDER BY name;

-- name: UpdatePermission :one
UPDATE permissions 
SET name = $2, 
    description = $3, 
    resource = $4
WHERE id = $1
RETURNING id, name, description, resource;

-- name: DeletePermission :exec
DELETE FROM permissions WHERE id = $1;

-- name: PermissionExists :one
SELECT EXISTS(SELECT 1 FROM permissions WHERE name = $1);

-- name: CountPermissions :one
SELECT COUNT(*) FROM permissions;

-- name: PermissionInUse :one
SELECT EXISTS(
    SELECT 1 FROM role_permissions 
    WHERE permission_id = $1
);

-- name: GetPermissionsForRole :many
SELECT p.id, p.name, p.description, p.resource
FROM permissions p
JOIN role_permissions rp ON p.id = rp.permission_id
WHERE rp.role_name = $1
ORDER BY p.name;
