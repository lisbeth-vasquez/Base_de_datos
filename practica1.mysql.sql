create database practica1;
show databases;
use practica1;
create table estudiante(
id_estudiante int auto_increment primary key,
nombre varchar (20) not null, 
correo varchar (25) unique, 
edad int check (edad>=18),
pais varchar (20) default "el salvador" 
);
create table curso(
id_curso int auto_increment primary key, 
nombre varchar (25) not null,
duracion int); 
create table inscripcion(
id_inscripcion int auto_increment primary key,
fecha_curso date, 
id_estudiante int,
id_curso int,
foreign key (id_estudiante)
references estudiante (id_estudiante),
foreign key (id_curso)
references curso (id_curso));
show tables;
describe Estudiante;  
describe curso;
describe inscripcion;
insert into estudiante(nombre,correo,edad) values 
("brenda", "brenda@google.com",18),
("brigitte", "brigitte@google.com",18);
 
insert into curso (nombre,duracion) values
("brigitte",2),
("brenda",3); 

insert into inscripcion (id_estudiante, id_curso) values 
(1,1),
(1,1);
select*from inscripcion;

select*from estudiante;