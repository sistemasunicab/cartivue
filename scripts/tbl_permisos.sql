DROP TABLE IF EXISTS tbl_permisos;

CREATE TABLE tbl_permisos (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  id_rol INT UNSIGNED NOT NULL,
  id_menu INT UNSIGNED NOT NULL,
  autorizado TINYINT UNSIGNED NOT NULL DEFAULT 0,
  CONSTRAINT fk_tbl_permisos_tbl_roles FOREIGN KEY (id_rol) REFERENCES tbl_roles (id),
  CONSTRAINT fk_tbl_permisos_tbl_menus FOREIGN KEY (id_menu) REFERENCES tbl_menus (id),
  UNIQUE KEY uk_rol_menu (id_rol, id_menu)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

-- Ejemplo: admin ve todos los menús
INSERT INTO tbl_permisos (id_rol, id_menu, autorizado) VALUES
(1, 1, 1), (1, 2, 1), (1, 3, 1),
(1, 4, 1), (1, 5, 1), (1, 6, 1), (1, 7, 1), (1, 8, 1), (1, 9, 1), (1, 10, 1);

-- Ejemplo: usuario estándar solo ve algunos
-- INSERT INTO tbl_permisos (id_rol, id_menu) VALUES
-- (2, 1), (2, 4), (2, 5), (2, 6), (2, 7);

INSERT INTO tbl_permisos (id_rol, id_menu, autorizado) VALUES
(1, 11, 1), (1, 12, 1), (1, 13, 1);

INSERT INTO tbl_permisos (id_rol, id_menu, autorizado) VALUES
(1, 14, 1), (1, 15, 1);