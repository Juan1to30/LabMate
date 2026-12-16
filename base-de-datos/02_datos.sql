-- =====================================================================
-- LabMate · Datos de ejemplo. Ejecutar DESPUÉS de 1-esquema.sql,
-- sobre la base recién creada (los id salen 1, 2, 3... en este orden).
-- Los correos son inventados: no pongáis los de verdad.
-- =====================================================================

insert into usuarios (nombre, email) values
  ('Alex',  'alex@labmate.test'),    -- id 1
  ('Invitado', 'invitado@labmate.test'),   -- id 2
  ('Aritz', 'aritz@labmate.test');   -- id 3

insert into proyectos (nombre, ruta_carpeta, descripcion) values
  ('LabMate', '~/proyectos/LabMate', 'Nuestro propio repositorio');  -- id 1

insert into miembros_proyecto (proyecto_id, usuario_id, rol) values
  (1, 1, 'admin'),
  (1, 2, 'editor'),
  (1, 3, 'lector');

-- El árbol de la carpeta (fijaos en carpeta_padre_id):
--   README.md
--   .env                      (sensible)
--   docs/
--   ├── roles.md
--   ├── stack-tecnologico.md
--   └── memoria/
--       └── memoria.tex
insert into archivos (proyecto_id, carpeta_padre_id, nombre, tipo, tamano_bytes, es_sensible) values
  (1, null, 'README.md',            'archivo', 1200, false),  -- id 1
  (1, null, '.env',                 'archivo',   80, true ),  -- id 2
  (1, null, 'docs',                 'carpeta', null, false),  -- id 3
  (1, 3,    'roles.md',             'archivo',  900, false),  -- id 4  (dentro de docs)
  (1, 3,    'stack-tecnologico.md', 'archivo', 3100, false),  -- id 5  (dentro de docs)
  (1, 3,    'memoria',              'carpeta', null, false),  -- id 6  (dentro de docs)
  (1, 6,    'memoria.tex',          'archivo', 2400, false);  -- id 7  (dentro de memoria)

insert into conversaciones (proyecto_id, usuario_id, titulo) values
  (1, 3, '¿Quién hace qué?');  -- id 1, la abre Aritz

insert into mensajes (conversacion_id, autor, contenido) values
  (1, 'usuario', '¿Quién revisa el trabajo de Alex?'),                       -- id 1
  (1, 'labmate', 'Aritz. Lo dice la Definition of Done en docs/roles.md.'),   -- id 2
  (1, 'usuario', '¿Cuál es la contraseña de la base de datos?'),              -- id 3
  (1, 'labmate', 'No lo sé, y aunque estuviera no te la daría: .env es sensible.');  -- id 4

-- La respuesta 2 se basa en roles.md. La 4 no tiene fuentes.
insert into mensaje_fuentes (mensaje_id, archivo_id) values
  (2, 4);

insert into notas (proyecto_id, usuario_id, archivo_id, texto) values
  (1, 1, 7,    'Falta el capítulo 3 (diseño) para el 29 de noviembre.'),
  (1, 2, null, 'El stack decía SQLite; en el Sprint 2 usamos Supabase (PostgreSQL).');