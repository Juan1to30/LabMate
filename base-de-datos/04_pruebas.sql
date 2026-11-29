-- =====================================================================
-- LabMate · Pruebas del Sprint 2. Ejecutar después de 02_datos.sql.
-- =====================================================================

-- Añadir src/labmate.py al árbol (luego la consulta recursiva lo saca como src/labmate.py)
insert into archivos (proyecto_id, carpeta_padre_id, nombre, tipo) values (1, null, 'src', 'carpeta');
insert into archivos (proyecto_id, carpeta_padre_id, nombre, tipo, tamano_bytes)
values (1, (select id from archivos where nombre = 'src'), 'labmate.py', 'archivo', 3500);

-- ROMPER LAS REGLAS (cada una TIENE que dar error; ejecutarlas de una en una)
-- a) Dos archivos con el mismo nombre en la misma carpeta -> error 23505 (unique)
insert into archivos (proyecto_id, carpeta_padre_id, nombre, tipo) values (1, 3, 'roles.md', 'archivo');
-- b) Un rol que no existe -> error 23514 (check rol)
insert into miembros_proyecto (proyecto_id, usuario_id, rol) values (1, 1, 'jefe');
