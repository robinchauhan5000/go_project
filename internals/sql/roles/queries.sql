-- name: CreateRole :one
INSERT INTO roles (name, description)
VALUES ($1, $2)
RETURNING name, description;

-- name: GetRoleByName :one
SELECT name, description 
FROM roles 
WHERE name = $1;

-- name: ListRoles :many
SELECT name, description 
FROM roles 
ORDER BY name;

-- name: UpdateRole :one
UPDATE roles 
SET description = $2
WHERE name = $1
RETURNING name, description;

-- name: DeleteRole :exec
DELETE FROM roles WHERE name = $1;

-- name: RoleExists :one
SELECT EXISTS(SELECT 1 FROM roles WHERE name = $1);

-- name: CountRoles :one
SELECT COUNT(*) FROM roles;

-- name: RoleInUse :one
SELECT EXISTS(
    SELECT 1 FROM role_permissions 
    WHERE role_name = $1
);

-- name: ListRolesWithPermissionCount :many
SELECT r.name, r.description, COUNT(rp.permission_id) as permission_count
FROM roles r
LEFT JOIN role_permissions rp ON r.name = rp.role_name
GROUP BY r.name, r.description
ORDER BY r.name;
