-- name: AssignPermissionToRole :exec
INSERT INTO role_permissions (role_name, permission_id) 
VALUES ($1, $2)
ON CONFLICT (role_name, permission_id) DO NOTHING;

-- name: RemovePermissionFromRole :exec
DELETE FROM role_permissions 
WHERE role_name = $1 AND permission_id = $2;

-- name: GetRolePermissions :many
SELECT p.id, p.name, p.description, p.resource
FROM role_permissions rp
JOIN permissions p ON rp.permission_id = p.id
WHERE rp.role_name = $1
ORDER BY p.name;

-- name: GetPermissionRoles :many
SELECT r.name, r.description
FROM role_permissions rp
JOIN roles r ON rp.role_name = r.name
WHERE rp.permission_id = $1
ORDER BY r.name;

-- name: RoleHasPermission :one
SELECT EXISTS(
    SELECT 1 FROM role_permissions 
    WHERE role_name = $1 AND permission_id = $2
);

-- name: ListAllRolePermissions :many
SELECT rp.role_name, p.id, p.name, p.resource
FROM role_permissions rp
JOIN permissions p ON rp.permission_id = p.id
JOIN roles r ON rp.role_name = r.name
ORDER BY rp.role_name, p.name;

-- name: DeleteRolePermissions :exec
DELETE FROM role_permissions WHERE role_name = $1;

-- name: DeletePermissionFromAllRoles :exec
DELETE FROM role_permissions WHERE permission_id = $1;

-- name: CountPermissionsForRole :one
SELECT COUNT(*) FROM role_permissions WHERE role_name = $1;

-- name: CountRolesForPermission :one
SELECT COUNT(*) FROM role_permissions WHERE permission_id = $1;
