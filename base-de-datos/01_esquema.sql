-- =====================================================================
-- LabMate · Base de datos básica (Sprint 2)
-- Se ejecuta en Supabase: SQL Editor → pegar → Run. Base de datos vacía.
--
-- Regla de privacidad: aquí se guardan DATOS SOBRE el proyecto
-- (nombres de archivos, rutas, conversaciones, notas).
-- NUNCA el contenido de los archivos, ni contraseñas, ni claves.
--
-- Los tres tipos de relación que hay:
--   1:N       un proyecto tiene muchos archivos, conversaciones y notas
--   N:M       usuarios <-> proyectos (miembros_proyecto)
--             mensajes <-> archivos  (mensaje_fuentes)
--   RECURSIVA un archivo está dentro de una carpeta, que también es un
--             archivo de la misma tabla (archivos.carpeta_padre_id)
-- =====================================================================

-- Personas que usan LabMate
create table usuarios (
  id         bigint generated always as identity primary key,
  nombre     text not null,
  email      text not null unique,
  creado_en  timestamptz not null default now()
);

-- Cada carpeta de proyecto donde se abre LabMate
create table proyectos (
  id           bigint generated always as identity primary key,
  nombre       text not null,
  ruta_carpeta text not null,     -- dónde está la carpeta en el ordenador
  descripcion  text,
  creado_en    timestamptz not null default now()
);

-- Quién trabaja en qué proyecto y con qué permiso (N:M)
-- "lector" es lo normal al principio: LabMate solo lee.
create table miembros_proyecto (
  proyecto_id bigint not null references proyectos(id) on delete cascade,
  usuario_id  bigint not null references usuarios(id)  on delete cascade,
  rol         text   not null default 'lector'
              check (rol in ('lector', 'editor', 'admin')),
  primary key (proyecto_id, usuario_id)
);

-- Árbol de carpetas y archivos del proyecto (RELACIÓN RECURSIVA)
-- carpeta_padre_id apunta a otra fila de esta misma tabla.
-- Si es NULL, el archivo está en la raíz de la carpeta del proyecto.
create table archivos (
  id               bigint generated always as identity primary key,
  proyecto_id      bigint  not null references proyectos(id) on delete cascade,
  carpeta_padre_id bigint  references archivos(id) on delete cascade,
  nombre           text    not null,
  tipo             text    not null check (tipo in ('carpeta', 'archivo')),
  tamano_bytes     bigint  check (tamano_bytes >= 0),
  es_sensible      boolean not null default false,  -- .env, claves...: LabMate no lo lee nunca
  modificado_en    timestamptz,
  check (carpeta_padre_id <> id),                   -- una carpeta no puede ser su propio padre
  unique nulls not distinct (proyecto_id, carpeta_padre_id, nombre)  -- no hay dos iguales en la misma carpeta
);

-- Cada chat con LabMate dentro de un proyecto
create table conversaciones (
  id          bigint generated always as identity primary key,
  proyecto_id bigint not null references proyectos(id) on delete cascade,
  usuario_id  bigint not null references usuarios(id)  on delete cascade,
  titulo      text,
  creada_en   timestamptz not null default now()
);

-- Lo que se dice en cada chat: pregunta del usuario o respuesta de LabMate
create table mensajes (
  id              bigint generated always as identity primary key,
  conversacion_id bigint not null references conversaciones(id) on delete cascade,
  autor           text   not null check (autor in ('usuario', 'labmate')),
  contenido       text   not null,
  creado_en       timestamptz not null default now()
);

-- Qué archivos ha usado LabMate para responder (N:M)
-- Es la regla de "no inventar": una respuesta sin fuentes debe ser "no lo sé".
create table mensaje_fuentes (
  mensaje_id bigint not null references mensajes(id) on delete cascade,
  archivo_id bigint not null references archivos(id) on delete cascade,
  primary key (mensaje_id, archivo_id)
);

-- Notas y recuerdos del proyecto, para no empezar de cero en cada chat
create table notas (
  id          bigint generated always as identity primary key,
  proyecto_id bigint not null references proyectos(id) on delete cascade,
  usuario_id  bigint not null references usuarios(id)  on delete cascade,
  archivo_id  bigint references archivos(id) on delete set null,  -- opcional: nota sobre un archivo
  texto       text   not null,
  creada_en   timestamptz not null default now()
);

-- Índices: cada clave ajena con su índice, para que las búsquedas y los
-- borrados en cascada sean rápidos (Postgres no los crea solo).
create index on miembros_proyecto (usuario_id);
create index on archivos (carpeta_padre_id);
create index on conversaciones (proyecto_id);
create index on conversaciones (usuario_id);
create index on mensajes (conversacion_id);
create index on mensaje_fuentes (archivo_id);
create index on notas (proyecto_id);
create index on notas (usuario_id);
create index on notas (archivo_id);

-- Seguridad de Supabase: todo lo que está en "public" se puede leer desde
-- Internet con la clave pública. Activar RLS sin reglas = cerrado a todos
-- menos al panel de Supabase. Las reglas de quién ve qué, en el Sprint 3.
alter table usuarios          enable row level security;
alter table proyectos         enable row level security;
alter table miembros_proyecto enable row level security;
alter table archivos          enable row level security;
alter table conversaciones    enable row level security;
alter table mensajes          enable row level security;
alter table mensaje_fuentes   enable row level security;
alter table notas             enable row level security;