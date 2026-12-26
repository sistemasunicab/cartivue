DROP TABLE IF EXISTS tbl_permisos;
DROP TABLE IF EXISTS tbl_menus;

CREATE TABLE tbl_menus (
  id int UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  id_padre int UNSIGNED NOT NULL DEFAULT 0,
  nombre varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  ruta varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  icono varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci NOT NULL,
  orden int NOT NULL DEFAULT 0,
  activo int NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

-- Menús principales
INSERT INTO tbl_menus (id_padre, nombre, ruta, icono, orden, activo) VALUES
( 0, 'Inventarios y almacenes', '', '📦', 1, 1),
( 0, 'Compras y gastos', '/compras', '🛒', 2, 1),
( 0, 'Ingresos', '/ingresos', '💰', 3, 1);

-- Submenús de Inventarios
INSERT INTO tbl_menus (id_padre, nombre, ruta, icono, orden, activo) VALUES
(1, 'Animales', '/inventario/animales', '🐄', 1, 1),
(1, 'Cultivos', '/inventario/cultivos', '🌾', 2, 1),
(1, 'Insumos ganaderos', '/inventario/insumos-ganaderos', '🐑', 3, 1),
(1, 'Insumos agrícolas', '/inventario/insumos-agricolas', '🌱', 4, 1),
(1, 'Maquinaria', '/inventario/maquinaria', '🚜', 5, 1),
(1, 'Herramientas', '/inventario/herramientas', '🔧', 6, 1),
(1, 'Insumos mantenimiento', '/inventario/insumos-mantenimiento', '⚙️', 7, 1)
;

INSERT INTO tbl_menus (id_padre, nombre, ruta, icono, orden, activo) VALUES
(0, 'Historial animal', '', '🏷️', 4, 1);

INSERT INTO tbl_menus (id_padre, nombre, ruta, icono, orden, activo) VALUES
(11, 'Crear', '/historial/crear', '➕', 1, 1),
(11, 'Detalle Nacimientos', '/historial/detalleN', '📝', 2, 1)
;

INSERT INTO tbl_menus (id_padre, nombre, ruta, icono, orden, activo) VALUES
(11, 'Detalle Partos', '/historial/detalleP', '✨', 3, 1),
(11, 'Detalle Medicamentos', '/historial/detalleM', '🩺', 4, 1)
;