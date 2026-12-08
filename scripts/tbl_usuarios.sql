DROP TABLE IF EXISTS tbl_usuarios;

CREATE TABLE tbl_usuarios (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  id_rol INT UNSIGNED NOT NULL,
  email VARCHAR(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL UNIQUE,
  password VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  nombre VARCHAR(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  activo TINYINT(1) DEFAULT 1,
  fecha date NOT NULL,
  CONSTRAINT fk_tbl_usuarios_tbl_roles FOREIGN KEY (id_rol) REFERENCES tbl_roles (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

INSERT INTO tbl_usuarios (id_rol, email, password, nombre, activo, fecha) VALUES 
(1, 'psico01@unicab.org', SHA2('Admin123#', 256), 'JULIÁN MESA', 1, CURDATE())
;