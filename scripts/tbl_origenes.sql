DROP TABLE IF EXISTS tbl_origenes;

CREATE TABLE tbl_origenes (
  id int UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  origen varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

INSERT INTO tbl_origenes (origen) VALUES 
('NA');

UPDATE tbl_origenes SET id = 0 WHERE origen = 'NA';

ALTER TABLE tbl_origenes
  MODIFY id int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;

INSERT INTO tbl_origenes (origen) VALUES 
('COMPRA'),
('NACIMIENTO CARTI')
;