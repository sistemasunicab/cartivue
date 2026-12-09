DROP TABLE IF EXISTS tbl_prueba;

CREATE TABLE tbl_prueba (
  id int UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  prueba varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

INSERT INTO tbl_prueba (prueba) VALUES
('PRUEBA1'),
('PRUEBA2'),
('PRUEBA3')
;