DROP TABLE IF EXISTS tbl_inventarios_ac;

CREATE TABLE tbl_inventarios_ac (
  id int UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  id_producto int NOT NULL,
  id_usuario int NOT NULL,
  cantidad int NOT NULL DEFAULT 0,
  precio int UNSIGNED NOT NULL DEFAULT 0,
  observaciones varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  fecha date NOT NULL,
  CONSTRAINT fk_tbl_inventarios_ac_tbl_productos FOREIGN KEY (id_producto) REFERENCES tbl_productos (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;