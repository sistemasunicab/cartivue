DROP TABLE IF EXISTS tbl_gastos_ingresos;

CREATE TABLE tbl_gastos_ingresos (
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
  CONSTRAINT fk_tbl_gastos_ingresos_tbl_productos FOREIGN KEY (id_producto) REFERENCES tbl_productos (id),
  CONSTRAINT fk_tbl_gastos_ingresos_tbl_usuarios FOREIGN KEY (id_usuario) REFERENCES tbl_usuarios (id),
  CONSTRAINT fk_tbl_gastos_ingresos_tbl_proveedores FOREIGN KEY (id_proveedor) REFERENCES tbl_proveedores (id),
  CONSTRAINT fk_tbl_gastos_ingresos_tbl_formas_pago FOREIGN KEY (id_forma_pago) REFERENCES tbl_formas_pago (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;