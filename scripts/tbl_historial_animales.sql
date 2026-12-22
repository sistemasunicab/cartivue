DROP TABLE IF EXISTS tbl_historial_animales;

CREATE TABLE tbl_historial_animales (
  id int UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  id_producto int UNSIGNED NOT NULL,
  id_padre int UNSIGNED NOT NULL,
  id_madre int UNSIGNED NOT NULL,
  id_usuario int UNSIGNED NOT NULL,
  id_origen int UNSIGNED NOT NULL,
  fecha date NOT NULL,
  CONSTRAINT uk_tbl_historial_animales UNIQUE (id_producto, id_padre, id_madre),
  CONSTRAINT fk_tbl_historial_animales_tbl_productos FOREIGN KEY (id_producto) REFERENCES tbl_productos (id),
  CONSTRAINT fk_tbl_historial_animales_tbl_productos_padre FOREIGN KEY (id_padre) REFERENCES tbl_productos (id),
  CONSTRAINT fk_tbl_historial_animales_tbl_productos_madre FOREIGN KEY (id_madre) REFERENCES tbl_productos (id),
  CONSTRAINT fk_tbl_historial_animales_tbl_usuarios FOREIGN KEY (id_usuario) REFERENCES tbl_usuarios (id),
  CONSTRAINT fk_tbl_historial_animales_tbl_origenes FOREIGN KEY (id_origen) REFERENCES tbl_origenes (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

