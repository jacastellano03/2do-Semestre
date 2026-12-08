-- Nombre: Alejandro Castellano
-- Grupo: Castellano Jhoel
-- Proyecto: Proyecto integrador - Gimnasio - 01_schema.sql
-- Docente: Fabian Aguirre - Base de Datos I

/* =========================================================
   0) LIMPIEZA
   Permite volver a ejecutar el script desde cero.
   Se borra en orden inverso: primero las tablas hijas.
   ========================================================= */

DROP TABLE IF EXISTS asistencias;
DROP TABLE IF EXISTS clases;
DROP TABLE IF EXISTS membresias;
DROP TABLE IF EXISTS especialidades_entrenadores;
DROP TABLE IF EXISTS telefonos_socios;
DROP TABLE IF EXISTS entrenadores;
DROP TABLE IF EXISTS planes;
DROP TABLE IF EXISTS socios;


/* =========================================================
   1) socios: personas inscritas en el gimnasio 
   ========================================================= */

CREATE TABLE socios (
id serial primary key,                    
cedula varchar(15) not null unique,       
nombres varchar(60) not null,             
apellidos varchar(60) not null,
fecha_nacimiento date not null,           
correo varchar(100) unique,               
fecha_registro date not null              
);


/* =========================================================
   2) planes: productos que vende el gimnasio (RN2)
   ========================================================= */

CREATE TABLE planes (
id serial primary key,
nombre varchar(40) not null unique,       
duracion_dias smallint not null,          
precio numeric(6,2) not null,             
descripcion varchar(200)                  
);


/* =========================================================
   3) entrenadores: personas que dictan las clases (RN6)
   ========================================================= */

CREATE TABLE entrenadores (
id serial primary key,
cedula varchar(10) not null unique,       
nombres varchar(60) not null,
apellidos varchar(60) not null,
telefono varchar(15) not null
);


/* =========================================================
   4) telefonos_socios: atributo multivaluado de socio (RN1)
   Relacion: socios 1 : N telefonos_socios
   ========================================================= */

CREATE TABLE telefonos_socios (
id serial primary key,
socio_id int not null,                    
numero varchar(15) not null,              
tipo varchar(20) not null,               
unique (socio_id, numero),                
foreign key (socio_id) references socios(id)
);


/* =========================================================
   5) especialidades_entrenadores: atributo multivaluado
   Relacion: entrenadores 1 : N especialidades_entrenadores
   ========================================================= */

CREATE TABLE especialidades_entrenadores (
id serial primary key,
entrenador_id int not null,
especialidad varchar(40) not null,       
unique (entrenador_id, especialidad),     
foreign key (entrenador_id) references entrenadores(id)
);


/* =========================================================
   6) membresias: compra de un plan por parte de un socio (RN3, RN4)
   Relaciones: socios 1 : N membresias  y  planes 1 : N membresias
   fecha_fin y estado no se guardan: se calculan con
   fecha_inicio + planes.duracion_dias
   ========================================================= */

CREATE TABLE membresias (
id serial primary key,
socio_id int not null,                    
plan_id int not null,                    
fecha_inicio date not null,
precio_pagado numeric(6,2) not null,      
foreign key (socio_id) references socios(id),
foreign key (plan_id) references planes(id)
);


/* =========================================================
   7) clases: actividad grupal con horario fijo (RN6)
   Relacion: entrenadores 1 : N clases
   ========================================================= */

CREATE TABLE clases (
id serial primary key,
nombre varchar(40) not null,              
dia_semana varchar(10) not null,         
hora_inicio time not null,
hora_fin time not null,
capacidad smallint not null,           
entrenador_id int not null,             
unique (entrenador_id, dia_semana, hora_inicio), 
foreign key (entrenador_id) references entrenadores(id)
);


/* =========================================================
   8) asistencias: tabla intermedia entre socios y clases
   Relacion: socios N : M clases
   (un socio va a muchas clases y una clase recibe muchos socios)
   ========================================================= */

CREATE TABLE asistencias (
id serial primary key,
socio_id int not null,
clase_id int not null,
fecha date not null,                     
hora_entrada time not null,              
unique (socio_id, clase_id, fecha),      
foreign key (socio_id) references socios(id),
foreign key (clase_id) references clases(id)
);