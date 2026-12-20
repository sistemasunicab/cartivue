DROP TABLE IF EXISTS tbl_inventarios_mhr;
DROP TABLE IF EXISTS tbl_maquinas_herramientas;

CREATE TABLE tbl_maquinas_herramientas (
  id int UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  id_categoria int UNSIGNED NOT NULL,
  id_ubicacion int UNSIGNED NOT NULL,
  id_marca int UNSIGNED NOT NULL,
  codigo varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  unidad varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  nombre varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  modelo varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  estado_conservacion varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  CONSTRAINT fk_tbl_maquinas_herramientas_tbl_categorias FOREIGN KEY (id_categoria) REFERENCES tbl_categorias (id),
  CONSTRAINT fk_tbl_maquinas_herramientas_tbl_ubicaciones FOREIGN KEY (id_ubicacion) REFERENCES tbl_ubicaciones (id),
  CONSTRAINT fk_tbl_maquinas_herramientas_tbl_marcas FOREIGN KEY (id_marca) REFERENCES tbl_marcas (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

INSERT INTO tbl_maquinas_herramientas (id_categoria, id_ubicacion, id_marca, codigo, unidad, nombre, modelo, estado_conservacion) VALUES 
(26, 6, 1, 'MHR_', 'UN', 'MACHETE', 'NA', 'NA'),
(26, 6, 1, 'MHR_', 'UN', 'TIJERA PODADORA', 'NA', 'NA'),
(28, 6, 1, 'MHR_', 'UN', 'AZADON', 'NA', 'NA'),
(28, 6, 1, 'MHR_', 'UN', 'PALA', 'NA', 'NA'),
(31, 6, 1, 'MHR_', 'UN', 'MARTILLO', 'NA', 'NA'),
(31, 6, 1, 'MHR_', 'UN', 'DESTORNILLADOR DE PALA', 'NA', 'NA'),
(31, 6, 1, 'MHR_', 'UN', 'DESTORNILLADOR DE ESTRELLA', 'NA', 'NA')
;

UPDATE tbl_maquinas_herramientas SET codigo = CONCAT(codigo, id_categoria, "_", id_ubicacion, "_", id); 

INSERT INTO tbl_maquinas_herramientas (id_categoria, id_ubicacion, id_marca, codigo, unidad, nombre, modelo, estado_conservacion) VALUES 
(74, 6, 1, 'MHR_', 'KILO', 'ALAMBRE DE PÚAS', 'NA', 'NA'),
(74, 13, 1, 'MHR_', 'M2', 'MALLA GALLINERO', 'NA', 'NA'),
(75, 6, 1, 'MHR_', 'GALÓN', 'GASOLINA CORRIENTE', 'NA', 'NA'),
(75, 6, 1, 'MHR_', 'GALÓN', 'ACPM', 'NA', 'NA')
;

UPDATE tbl_maquinas_herramientas SET codigo = CONCAT(codigo, id_categoria, "_", id_ubicacion, "_", id)
WHERE codigo = 'MHR_';