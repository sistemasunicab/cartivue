DROP TABLE IF EXISTS tbl_detalles_historial;

CREATE TABLE tbl_detalles_historial (
  id int UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  id_historial int UNSIGNED NOT NULL,
  id_usuario int UNSIGNED NOT NULL,
  fecha_nacimiento date NOT NULL,
  peso_nacimiento varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  cantidad_partos int NOT NULL DEFAULT 0,
  cantidad_nacimientos int NOT NULL DEFAULT 0,
  cantidad_muertes int NOT NULL DEFAULT 0,
  fecha_concepcion date NOT NULL,
  fecha_vacunacion date NOT NULL,
  vacuna varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  fecha_desparacitacion date NOT NULL,
  parasito varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  fecha_vitaminas date NOT NULL,
  vitamina varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  fecha_sacrificio date NOT NULL,
  observaciones varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  fecha date NOT NULL,
  CONSTRAINT fk_tbl_detalles_historial_tbl_historial_animales FOREIGN KEY (id_historial) REFERENCES tbl_historial_animales (id),
  CONSTRAINT fk_tbl_detalles_historial_tbl_usuarios FOREIGN KEY (id_usuario) REFERENCES tbl_usuarios (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

