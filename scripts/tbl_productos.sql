DROP TABLE IF EXISTS tbl_inventarios_ac;
DROP TABLE IF EXISTS tbl_productos;

CREATE TABLE tbl_productos (
  id int UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  id_categoria int UNSIGNED NOT NULL,
  id_ubicacion int UNSIGNED NOT NULL,
  codigo_producto varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  unidad varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  producto varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  CONSTRAINT fk_tbl_productos_tbl_categorias FOREIGN KEY (id_categoria) REFERENCES tbl_categorias (id),
  CONSTRAINT fk_tbl_productos_tbl_ubicaciones FOREIGN KEY (id_ubicacion) REFERENCES tbl_ubicaciones (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

INSERT INTO tbl_productos (id_categoria, id_ubicacion, codigo_producto, unidad, producto) VALUES 
(3, 13, 'PRO_', 'UN', 'GALLINA'),
(3, 13, 'PRO_', 'UN', 'PATO'),
(3, 13, 'PRO_', 'UN', 'POLLO'),
(3, 13, 'PRO_', 'UN', 'HUEVOS'),
(6, 10, 'PRO_', 'UN', 'CABRA'),
(10, 10, 'PRO_', 'UN', 'OVEJA'),
(4, 20, 'PRO_', 'UN', 'VACA'),
(4, 20, 'PRO_', 'BOTELLA', 'LECHE'),
(4, 20, 'PRO_', 'LIBRA', 'QUESO'),

(20, 15, 'PRO_', 'UN', 'LECHUGA'),
(20, 15, 'PRO_', 'UN', 'PEPINO'),
(20, 15, 'PRO_', 'UN', 'ZUCCHINI'),
(13, 15, 'PRO_', 'ATADO', 'PEREJIL'),
(13, 15, 'PRO_', 'ATADO', 'HIERBABUENA'),
(13, 15, 'PRO_', 'ATADO', 'ROMERO'),
(19, 15, 'PRO_', 'LIBRA', 'MANZANA'),
(19, 15, 'PRO_', 'LIBRA', 'UCHUVA')
;

UPDATE tbl_productos SET codigo_producto = CONCAT(codigo_producto, id_categoria, "_", id_ubicacion, "_", id); 

INSERT INTO tbl_productos (id_categoria, id_ubicacion, codigo_producto, unidad, producto) VALUES 
(60, 11, 'PRO_', 'PACA', 'PAJA SECA'),
(60, 11, 'PRO_', 'BULTO', 'VIRUTA DE MADERA')
;

INSERT INTO tbl_productos (id_categoria, id_ubicacion, codigo_producto, unidad, producto) VALUES 
(43, 6, 'PRO_', 'UN', 'COSTAL'),
(43, 11, 'PRO_', 'UN', 'CANASTILLA PLÁSTICA')
;

INSERT INTO tbl_productos (id_categoria, id_ubicacion, codigo_producto, unidad, producto) VALUES 
(101, 6, 'PRO_', 'UN', 'RESMA PAPEL CARTA'),
(101, 6, 'PRO_', 'UN', 'SILLAS DE ESCRITORIO'),
(88, 6, 'PRO_', 'UN', 'AGRÓNOMO'),
(88, 6, 'PRO_', 'UN', 'TOPÓGRAFO'),
(88, 6, 'PRO_', 'UN', 'VETERINARIO'),
(96, 6, 'PRO_', 'UN', 'CUMPLEAÑOS'),
(96, 6, 'PRO_', 'UN', 'CAPACITACIÓN'),
(96, 6, 'PRO_', 'UN', 'EVENTO INSTITUCIONAL')
;

UPDATE tbl_productos SET codigo_producto = CONCAT(codigo_producto, id_categoria, "_", id_ubicacion, "_", id) 
WHERE codigo_producto = 'PRO_'; 

INSERT INTO tbl_productos (id_categoria, id_ubicacion, codigo_producto, unidad, producto) VALUES 
(3, 0, 'NA', 'NA', 'NA');

UPDATE tbl_productos SET id = 0 WHERE producto = 'NA';