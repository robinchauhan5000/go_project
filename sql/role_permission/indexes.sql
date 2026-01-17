CREATE TABLE role_permissions (
    role_name user_type NOT NULL,
    permission_id INTEGER NOT NULL,
    PRIMARY KEY (role_name, permission_id),
    FOREIGN KEY (role_name) REFERENCES roles(name),
    FOREIGN KEY (permission_id) REFERENCES permissions(id)
);