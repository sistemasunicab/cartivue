DROP TABLE IF EXISTS tbl_nacimientos;

CREATE TABLE tbl_nacimientos (
  id int UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  id_historial int UNSIGNED NOT NULL,
  id_usuario int UNSIGNED NOT NULL,
  fecha_nc date NOT NULL,
  peso_nc varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL DEFAULT '0',
  fecha_sacrificio varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL DEFAULT '',
  observaciones varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  fecha date NOT NULL,
  CONSTRAINT fk_tbl_nacimientos_tbl_historial_animales FOREIGN KEY (id_historial) REFERENCES tbl_historial_animales (id),
  CONSTRAINT fk_tbl_nacimientos_tbl_usuarios FOREIGN KEY (id_usuario) REFERENCES tbl_usuarios (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

