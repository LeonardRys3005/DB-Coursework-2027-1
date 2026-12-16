-- LA MESA: datos iniciales de demostración
-- Ejecutar después de 01_esquema.sql.
-- Inserta empleados, platillos y mesas de ejemplo. No crea tablas ni funciones.

-- Empleados de prueba
insert into public.employees(name,email,password,role,phone,detail) values
('Ari','ari@lamesa.com','Ari1234','administrador','','Administrador principal'),
('Miguel','miguel@lamesa.com','Miguel1234','administrador','','Administrador'),
('Andrea López','andrea@lamesa.com','Andrea1234','mesero','','Vespertino'),
('Sofía Pérez','sofia@lamesa.com','Sofia1234','mesero','','Matutino'),
('Marco Ruiz','marco@lamesa.com','Marco1234','chef','','Cocina caliente'),
('Valeria Torres','valeria@lamesa.com','Valeria1234','chef','','Postres y panadería')
on conflict (email) do nothing;

-- Platillos de ejemplo y asignación de chef
insert into public.dishes(name,price,category,emoji,description,available,chef_id)
select v.name,v.price,v.category,v.emoji,v.description,true,e.id
from (values
 ('Pasta cremosa de la casa',185::numeric,'Plato fuerte','🍝','Pasta con salsa cremosa, hierbas y parmesano.','Marco Ruiz'),
 ('Ensalada de temporada',125::numeric,'Entrada','🥗','Hojas frescas, vegetales y vinagreta.','Marco Ruiz'),
 ('Sopa del día',95::numeric,'Entrada','🍲','Preparada con ingredientes frescos.','Marco Ruiz'),
 ('Pastel de chocolate',85::numeric,'Postre','🍰','Pastel suave con chocolate.','Valeria Torres'),
 ('Agua fresca',38::numeric,'Bebida','🍋','Agua de fruta de temporada.','Valeria Torres'),
 ('Tacos de hongos',145::numeric,'Plato fuerte','🌮','Hongos salteados, hierbas y salsa.','Marco Ruiz')
) as v(name,price,category,emoji,description,chef_name)
join public.employees e on e.name=v.chef_name
where not exists (select 1 from public.dishes d where d.name=v.name);

-- Mesas de ejemplo
insert into public.dining_tables(name,capacity) values
('M-01',2),('M-02',4),('M-03',4),('M-04',6),('T-01',4)
on conflict (name) do nothing;
