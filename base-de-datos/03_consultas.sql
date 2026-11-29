-- =====================================================================
-- LabMate · Tres consultas para enseñar en la presentación.
-- Ejecutar una a una en el SQL Editor de Supabase.
-- =====================================================================

-- 1) LA RECURSIVA: dibujar el árbol de carpetas con su ruta completa.
--    Empieza por lo que está en la raíz (carpeta_padre_id NULL) y, en cada
--    vuelta, añade los hijos de lo que ya tiene, hasta que no quedan más.
with recursive arbol as (
  select id, nombre, tipo, es_sensible,
         nombre::text as ruta, 0 as nivel
  from archivos
  where proyecto_id = 1 and carpeta_padre_id is null

  union all

  select a.id, a.nombre, a.tipo, a.es_sensible,
         arbol.ruta || '/' || a.nombre, arbol.nivel + 1
  from archivos a
  join arbol on a.carpeta_padre_id = arbol.id
)
select repeat('    ', nivel) || nombre as arbol, ruta, tipo, es_sensible
from arbol
order by ruta;

-- 2) NO INVENTAR: cada respuesta de LabMate con los archivos en que se basa.
--    Si no tiene fuentes, sale "sin fuentes".
select m.id, m.contenido as respuesta,
       coalesce(string_agg(a.nombre, ', '), 'sin fuentes') as fuentes
from mensajes m
left join mensaje_fuentes f on f.mensaje_id = m.id
left join archivos a        on a.id = f.archivo_id
where m.autor = 'labmate'
group by m.id, m.contenido
order by m.id;

-- 3) PERMISOS: quién está en el proyecto y qué puede hacer.
select p.nombre as proyecto, u.nombre as persona, mp.rol
from miembros_proyecto mp
join usuarios  u on u.id = mp.usuario_id
join proyectos p on p.id = mp.proyecto_id
order by mp.rol, u.nombre;