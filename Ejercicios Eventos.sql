-- Ejercicio # 1:  
-- Crea un evento que aumente la superficie de los países en 5% cada año.
create event aumentar_superficie
on schedule every 1 YEAR 
starts CURRENT_TIMESTAMP 
do 
update worldC3.country_temp 
set SurfaceArea = SurfaceArea * 1.05;

show events;

select SurfaceArea from worldC3.country c;
select SurfaceArea from worldC3.country_temp ct;

-- Ejercicio # 2: 
-- Crea un evento que registre en una tabla la cantidad de países por continente cada mes.
use world_c3;

create table country_count(
id_registro int PRIMARY KEY AUTO_INCREMENT,
    cantidad int not null,
    continente enum('Asia','Europe','North America','Africa','Oceania','Antarctica','South America') not null,
    fecha_registro DATE not null);

delimiter $$

create event ContarPaises
on schedule at current_timestamp + interval 1 month
on completion preserve
do
begin
	insert into country_count(cantidad, continente, fecha_registro)
	select count(*), Continent, LAST_DAY(CURRENT_DATE)
	from country
	group by Continent;
end$$
delimiter ;

show events;
-- Ejercicio # 3 :
-- Programa un evento que guarde un registro de cambios de población cada semana.

-- Ejercicio # 4 :
-- Crea un evento que elimine países sin ciudades registradas cada 3 meses. Este evento debe dejar una traza de cuáles fueron los países eliminado en otra tabla

-- Ejercicio # 5:
-- Crear un evento que elimine y mueva a otra tabla todos los datos de los  países que se independizaron hace más de 500 años. Este evento ocurre cada viernes.
