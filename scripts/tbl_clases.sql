DROP TABLE IF EXISTS tbl_productos;
DROP TABLE IF EXISTS tbl_categorias;
DROP TABLE IF EXISTS tbl_clases;

CREATE TABLE tbl_clases (
  id int UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  clase varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  descripcion varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

INSERT INTO tbl_clases (clase, descripcion) VALUES
('A', 'ANIMAL'),
('C', 'CULTIVO'),
('MHR', 'MAQUINARÍA, HERRAMIENTAS Y REPUESTOS'),
('IA', 'INSUMOS AGRÍCOLAS'),
('IG', 'INSUMOS GANADEROS'),
('IM', 'INSUMOS MANTENIMIENTO'),
('COM', 'COMPRAS Y GASTOS'),
('ING', 'INGRESOS')
;

INSERT INTO tbl_clases (clase, descripcion) VALUES
('NA', 'NA');

UPDATE tbl_clases SET id = 0 WHERE clase = 'NA';