DROP TABLE IF EXISTS tbl_productos;

CREATE TABLE tbl_productos (
  id int UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  id_categoria int NOT NULL,
  id_ubicacion int NOT NULL,
  codigo_producto varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  unidad varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  producto varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  CONSTRAINT fk_tbl_productos_tbl_categorias FOREIGN KEY (id_categoria) REFERENCES tbl_categorias (id),
  CONSTRAINT fk_tbl_productos_tbl_ubicaciones FOREIGN KEY (id_ubicacion) REFERENCES tbl_categorias (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;