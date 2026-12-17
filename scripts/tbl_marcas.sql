DROP TABLE IF EXISTS tbl_marcas;

CREATE TABLE tbl_marcas (
  id int UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  marca varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

INSERT INTO tbl_marcas (marca) VALUES 
('MARCA 1'),
('MARCA 2'),
('MARCA 3'),
('MARCA 4'),
('MARCA 5')
;