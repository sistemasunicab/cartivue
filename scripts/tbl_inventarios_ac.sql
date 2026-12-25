DROP TABLE IF EXISTS tbl_inventarios_ac;

CREATE TABLE tbl_inventarios_ac (
  id int UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  id_producto int UNSIGNED NOT NULL,
  id_usuario int UNSIGNED NOT NULL,
  id_proveedor int UNSIGNED NOT NULL,
  id_forma_pago int UNSIGNED NOT NULL,
  tipo varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  factura varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  cantidad int NOT NULL DEFAULT 0,
  precio int UNSIGNED NOT NULL DEFAULT 0,
  observaciones varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  fecha date NOT NULL,
  CONSTRAINT fk_tbl_inventarios_ac_tbl_productos FOREIGN KEY (id_producto) REFERENCES tbl_productos (id),
  CONSTRAINT fk_tbl_inventarios_ac_tbl_usuarios FOREIGN KEY (id_usuario) REFERENCES tbl_usuarios (id),
  CONSTRAINT fk_tbl_inventarios_ac_tbl_proveedores FOREIGN KEY (id_proveedor) REFERENCES tbl_proveedores (id),
  CONSTRAINT fk_tbl_inventarios_ac_tbl_formas_pago FOREIGN KEY (id_forma_pago) REFERENCES tbl_formas_pago (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

ALTER TABLE tbl_inventarios_ac ADD COLUMN nombre varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL DEFAULT 'NA';

INSERT INTO tbl_inventarios_ac (id_producto, id_usuario, id_proveedor, id_forma_pago, tipo, factura, 
cantidad, precio, observaciones, fecha, nombre) VALUES 
(0, 1, 1, 2, 'NA', 'NA', 0, 0, '', '2026-12-01', 'NA');

UPDATE tbl_inventarios_ac SET id = 0 WHERE id_producto = 0;

ALTER TABLE tbl_inventarios_ac
  MODIFY id int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;