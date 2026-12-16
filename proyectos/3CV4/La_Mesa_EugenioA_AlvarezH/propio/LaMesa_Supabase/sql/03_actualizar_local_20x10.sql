-- LA MESA | Migración del plano anterior 30x15 m al nuevo plano 20x10 m.
-- Esta migración conserva clientes, empleados, platillos, pedidos y reservaciones.
-- Requisito: la tabla public.mesa debe contener exactamente las mesas con IDs del 1 al 10.
-- Ejecutar UNA sola vez sobre la base de datos anterior. No ejecutar 00, 01 ni 02 después.

begin;

do $$
begin
  if (select count(*) from public.mesa) <> 10
     or exists (select 1 from public.mesa where id_mesa not between 1 and 10)
     or exists (
       select n from generate_series(1, 10) as n
       where not exists (select 1 from public.mesa m where m.id_mesa = n)
     ) then
    raise exception 'La migración requiere exactamente 10 mesas con IDs del 1 al 10. Revisa public.mesa antes de continuar.';
  end if;
end $$;

alter table public.mesa drop constraint if exists ck_mesa_dentro_local;
alter table public.mesa drop constraint if exists ex_mesas_sin_colision;

update public.mesa
set capacidad = case id_mesa
  when 1 then 2 when 2 then 2 when 3 then 2 when 4 then 2
  when 5 then 4 when 6 then 4
  when 7 then 8 when 8 then 8
  when 9 then 10 when 10 then 10
end,
coordenada_x = case id_mesa
  when 1 then 5.2 when 2 then 8.0 when 3 then 10.8 when 4 then 13.6
  when 5 then 5.3 when 6 then 9.0 when 7 then 12.8
  when 8 then 5.3 when 9 then 9.0 when 10 then 13.0
end,
coordenada_y = case id_mesa
  when 1 then 0.8 when 2 then 0.8 when 3 then 0.8 when 4 then 0.8
  when 5 then 3.2 when 6 then 3.2 when 7 then 3.0
  when 8 then 6.7 when 9 then 6.4 when 10 then 6.4
end,
dimension_x = case id_mesa
  when 1 then 0.8 when 2 then 0.8 when 3 then 0.8 when 4 then 0.8
  when 5 then 1.2 when 6 then 1.2 when 7 then 1.8
  when 8 then 1.8 when 9 then 2.2 when 10 then 2.2
end,
dimension_y = case id_mesa
  when 1 then 0.8 when 2 then 0.8 when 3 then 0.8 when 4 then 0.8
  when 5 then 0.9 when 6 then 0.9 when 7 then 1.3
  when 8 then 1.3 when 9 then 1.4 when 10 then 1.4
end;

alter table public.mesa
  add constraint ck_mesa_dentro_local check (
    coordenada_x + dimension_x <= 20 and coordenada_y + dimension_y <= 10
  );

alter table public.mesa
  add constraint ex_mesas_sin_colision exclude using gist (
    (box(point(coordenada_x::double precision, coordenada_y::double precision),
         point((coordenada_x + dimension_x)::double precision,
               (coordenada_y + dimension_y)::double precision))) with &&
  ) where (activa);

commit;

notify pgrst, 'reload schema';
