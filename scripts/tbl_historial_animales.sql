DROP TABLE IF EXISTS tbl_nacimientos;
DROP TABLE IF EXISTS tbl_partos;
DROP TABLE IF EXISTS tbl_medicamentos;
DROP TABLE IF EXISTS tbl_historial_animales;

CREATE TABLE tbl_historial_animales (
  id int UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  id_inventario int UNSIGNED NOT NULL,
  id_inventario_padre int UNSIGNED NOT NULL,
  id_inventario_madre int UNSIGNED NOT NULL,
  id_usuario int UNSIGNED NOT NULL,
  id_origen int UNSIGNED NOT NULL,
  fecha date NOT NULL,
  CONSTRAINT uk_tbl_historial_animales UNIQUE (id_inventario, id_inventario_padre, id_inventario_madre),
  CONSTRAINT fk_tbl_historial_animales_tbl_inventarios_ac FOREIGN KEY (id_inventario) REFERENCES tbl_inventarios_ac (id),
  CONSTRAINT fk_tbl_historial_animales_tbl_inventarios_ac_padre FOREIGN KEY (id_inventario_padre) REFERENCES tbl_inventarios_ac (id),
  CONSTRAINT fk_tbl_historial_animales_tbl_inventarios_ac_madre FOREIGN KEY (id_inventario_madre) REFERENCES tbl_inventarios_ac (id),
  CONSTRAINT fk_tbl_historial_animales_tbl_usuarios FOREIGN KEY (id_usuario) REFERENCES tbl_usuarios (id),
  CONSTRAINT fk_tbl_historial_animales_tbl_origenes FOREIGN KEY (id_origen) REFERENCES tbl_origenes (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

