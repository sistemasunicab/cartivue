DROP TABLE IF EXISTS tbl_productos;

CREATE TABLE tbl_productos (
  id int UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  id_categoria int UNSIGNED NOT NULL,
  id_ubicacion int UNSIGNED NOT NULL,
  codigo_producto varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL UNIQUE,
  unidad varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  producto varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  CONSTRAINT fk_tbl_productos_tbl_categorias FOREIGN KEY (id_categoria) REFERENCES tbl_categorias (id),
  CONSTRAINT fk_tbl_productos_tbl_ubicaciones FOREIGN KEY (id_ubicacion) REFERENCES tbl_categorias (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

INSERT INTO tbl_productos (id_categoria, id_ubicacion, codigo_producto, unidad, producto) VALUES 
(3, 13, 'PRO_3_13_1', 'UN', 'GALLINA'),
(3, 13, 'PRO_3_13_2', 'UN', 'PATO'),
(3, 13, 'PRO_3_13_3', 'UN', 'POLLO'),
(3, 13, 'PRO_3_13_4', 'UN', 'HUEVOS'),
(6, 10, 'PRO_6_10_1', 'UN', 'CABRA'),
(10, 10, 'PRO_10_10_1', 'UN', 'OVEJA'),
(4, 20, 'PRO_4_20_1', 'UN', 'VACA'),
(4, 20, 'PRO_4_20_2', 'BOTELLA', 'LECHE'),
(4, 20, 'PRO_4_20_3', 'LIBRA', 'QUESO'),

(20, 15, 'PRO_20_15_1', 'UN', 'LECHUGA'),
(20, 15, 'PRO_20_15_2', 'UN', 'PEPINO'),
(20, 15, 'PRO_20_15_3', 'UN', 'ZUCCHINI'),
(13, 15, 'PRO_13_15_1', 'ATADO', 'PEREJIL'),
(13, 15, 'PRO_13_15_2', 'ATADO', 'HIERBABUENA'),
(13, 15, 'PRO_13_15_3', 'ATADO', 'ROMERO'),
(19, 15, 'PRO_19_12_1', 'LIBRA', 'MANZANA'),
(19, 15, 'PRO_19_12_2', 'LIBRA', 'UCHUVA')
;