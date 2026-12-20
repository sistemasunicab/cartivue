DROP TABLE IF EXISTS tbl_inventarios_insumos_mhr;

CREATE TABLE tbl_inventarios_insumos_mhr (
  id int UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  id_maquina_herramienta int UNSIGNED NOT NULL,
  id_usuario int UNSIGNED NOT NULL,
  id_proveedor int UNSIGNED NOT NULL,
  id_forma_pago int UNSIGNED NOT NULL,
  tipo varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  factura varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  cantidad int NOT NULL DEFAULT 0,
  precio int UNSIGNED NOT NULL DEFAULT 0,
  observaciones varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  fecha date NOT NULL,
  fecha_vencimiento varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL DEFAULT '',
  CONSTRAINT fk_tbl_inventarios_insumos_mhr_tbl_maquinas_herramientas FOREIGN KEY (id_maquina_herramienta) REFERENCES tbl_maquinas_herramientas (id),
  CONSTRAINT fk_tbl_inventarios_insumos_mhr_tbl_usuarios FOREIGN KEY (id_usuario) REFERENCES tbl_usuarios (id),
  CONSTRAINT fk_tbl_inventarios_insumos_mhr_tbl_proveedores FOREIGN KEY (id_proveedor) REFERENCES tbl_proveedores (id),
  CONSTRAINT fk_tbl_inventarios_insumos_mhr_tbl_formas_pago FOREIGN KEY (id_forma_pago) REFERENCES tbl_formas_pago (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;