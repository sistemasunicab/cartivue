DROP TABLE IF EXISTS tbl_marcas;

CREATE TABLE tbl_marcas (
  id int UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  marca varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

/*INSERT INTO tbl_marcas (marca) VALUES 
('NA');

UPDATE tbl_marcas SET id = 0 WHERE marca = 'NA';

ALTER TABLE tbl_marcas
  MODIFY id UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;*/

INSERT INTO tbl_marcas (marca) VALUES 
('MARCA 1'),
('MARCA 2'),
('MARCA 3'),
('MARCA 4'),
('MARCA 5')
;

INSERT INTO tbl_marcas (marca) VALUES 
('NA');

UPDATE tbl_marcas SET id = 0 WHERE marca = 'NA';