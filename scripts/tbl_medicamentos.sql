DROP TABLE IF EXISTS tbl_medicamentos;

CREATE TABLE tbl_medicamentos (
  id int UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  id_historial int UNSIGNED NOT NULL,
  id_usuario int UNSIGNED NOT NULL,
  fecha_vacunacion varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL DEFAULT '',
  vacuna varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  fecha_desparacitacion varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL DEFAULT '',
  parasito varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  fecha_vitaminas varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL DEFAULT '',
  vitamina varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  observaciones varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  fecha date NOT NULL,
  CONSTRAINT fk_tbl_medicamentos_tbl_historial_animales FOREIGN KEY (id_historial) REFERENCES tbl_historial_animales (id),
  CONSTRAINT fk_tbl_medicamentos_tbl_usuarios FOREIGN KEY (id_usuario) REFERENCES tbl_usuarios (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

