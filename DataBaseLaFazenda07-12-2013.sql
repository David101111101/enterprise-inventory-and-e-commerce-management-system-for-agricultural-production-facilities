
CREATE DATABASE S_I_LaFazenda;

use S_I_LaFazenda;

-- inventario
 
 
 
CREATE TABLE sede (
	cod_sede BIGINT NOT NULL,
	nombre_sede nvarchar (30) NOT NULL,
	direccion_sede nvarchar (60) NOT NULL,
	telefono_sede BIGINT NOT NULL,
	PRIMARY KEY (cod_sede)
) ENGINE = INNODB; 

insert into sede values (1,'Planta Sembrado','Via Villavicencio - Restrepo Km 16',0786641631);
insert into sede values (2,'Planta Recepcion de Granos','Via Villavicencio- Apogeo Km 3',4345793631);
insert into sede values (3,'Planta Crianza','Via Villavicencio- bogota Km 21',9437586095);
INSERT INTO sede VALUES(04,'Planta Sacrificio','carrera 13 # 23 -54 bogota',71378654);
INSERT INTO sede VALUES(05,'Planta Procesos Cerdo','calle 26 # 23 a sur bogota',236323432);
INSERT INTO sede VALUES(06,'Sede Bosa','cra 80 fbis n 69 sur bogota',113513432);
INSERT INTO sede VALUES(07,'Sede Cedritos','avenida chile 22 n 72',7634532324);


 


CREATE TABLE inventario (
	cod_inventario BIGINT NOT NULL,
	total BIGINT NOT NULL,
nombre nchar (20),
cod_sede bigint not null,
tipo  varchar(10), -- PRODUCTO O ELEMENTO
	PRIMARY KEY (cod_inventario),
foreign key (cod_sede) references sede (cod_sede) 
) ENGINE = INNODB; 
 
 
 INSERT INTO inventario VALUES	(1, 10,'insumos',1,'producto');
 INSERT INTO inventario VALUES	(2, 80,'guantes',1,'elemento');
 INSERT INTO inventario VALUES 	(3, 20,'batas',1,'elemento');
 INSERT INTO inventario VALUES	(4, 30,'overol',1,'elemento');
 INSERT INTO inventario VALUES	(5,  5,'insumos',2,'producto');
 INSERT INTO inventario VALUES	(6, 10,'concentrado',2,'producto'); 
 INSERT INTO inventario VALUES	(7, 6,'Semillas',1,'producto') ;

-- planta recepcion de granos
 INSERT INTO inventario VALUES	(8, 10,'batas',2,'elemento') ;
 INSERT INTO inventario VALUES	(9, 10,'cascos',2,'elemento') ;
 INSERT INTO inventario VALUES	(10, 10,'guantes',2,'elemento');
 INSERT INTO inventario VALUES	(11, 10,'botas',2,'elemento') ;


-- planta  crianza
 INSERT INTO inventario VALUES	(12, 0,'concentrado',3,'producto');
 INSERT INTO inventario VALUES	(13, 10,'batas',3,'elemento') ;
 INSERT INTO inventario VALUES	(14, 10,'guantes',3,'elemento');
 INSERT INTO inventario VALUES	(15, 10,'botas',3,'elemento') ;


-- planta  sacrificio
 INSERT INTO inventario VALUES	(16, 0,'cerdos',4,'producto') ;
 INSERT INTO inventario VALUES	(17, 10,'batas',4,'elemento') ;
 INSERT INTO inventario VALUES	(18, 10,'guantes',4,'elemento');
 INSERT INTO inventario VALUES	(19, 10,'botas',4,'elemento') ;
 INSERT INTO inventario VALUES	(20, 0,'Cerdos Procesados',4,'producto') ;
 

-- planta  procesos cerdo
 INSERT INTO inventario VALUES	(21, 0,'Cerdos Procesados',5,'producto') ;
 INSERT INTO inventario VALUES	(22, 10,'batas',5,'elemento') ;
 INSERT INTO inventario VALUES	(23, 10,'guantes',5,'elemento');
 INSERT INTO inventario VALUES	(24, 10,'botas',5,'elemento') ;
 INSERT INTO inventario VALUES	(25, 0,'Paleta',5,'producto') ;
 INSERT INTO inventario VALUES	(26, 0,'Lomo',5,'producto') ;
 INSERT INTO inventario VALUES	(27, 0,'Osobuco',5,'producto') ;
 INSERT INTO inventario VALUES	(28, 0,'Pezuña',5,'producto') ;
 INSERT INTO inventario VALUES	(29, 0,'Chuleta',5,'producto') ;




CREATE TABLE producto (
	cod_producto BIGINT primary key,
	nombre_producto nvarchar (40) NOT NULL,
	precio BIGINT  NULL,
	descripcion nvarchar (200) NOT NULL
) ENGINE = INNODB;
 
 


 

insert into producto values(1,'insumos',null,'Semillas Agrupadas Por Bultos Esperando La Produccion En La Planta De Recepcion De Granos Para Convertirse En Concentrado');
insert into producto values(2,'concentrado',null,'Semillas Despues De Pasar Por El Proceso De Limpieza Y Desparacitacion En La Planta De Recepcion De Granos Listas Para Dar De Comer a Los Cerdos');
insert into producto values(3,'Cerdo a Procesar',null,'Producto Salido De La Planta De Sacrificio, Consiste en El Cerdo Dividido Por Partes');
insert into producto values(4,'Paleta',9000,'producto obtenido de las patas delanteras  del cerdo, salado en crudo y curado de forma natural');
insert into producto values(5,'Lomo',9000,'producto obtenido de la carne del cerdo que están junto al espinazo y bajo las costillas');
insert into producto values(6,'Pezuña',4000,'es una uña muy desarrollada, compuesta por queratina, que cubre los dedos de las patas en los animales');
insert into producto values(7,'Osobuco',11000,'El jarrete con hueso');
insert into producto values(8,'Chuleta',15000,' corte de carne realizado chope al espinado del cerdo que suele contener chope o parte de una vértebra');


insert into producto values(9,'guantes',3000,'guantes elasticos');
insert into producto values(10,'botas',6000,'Botas de latex');
insert into producto values(11,'overol',12000,'overol enterizo blanco');
insert into producto values(12,'casco',5000,'casco protector por seguridad');
insert into producto values(13,'bata',10000,'bata blanca'); 
 insert into producto values(14,'Semillas',null,'Semillas de la planta 1');

 insert into producto values(15,'Cerdos',null,'Los Cerdos En Engorde que llegan a la sede de sacrificio');

  
CREATE TABLE usuario (
	nombre_usuario nvarchar (90) NOT NULL,
	password_usuario nvarchar (16) NOT NULL,
	perfil_usuario nvarchar (60) NOT NULL,
  estado varchar (9) not null,
	PRIMARY KEY (nombre_usuario)
) ENGINE = INNODB; 


-- /////////////// EMPLEADO CONDUCTOR////////////////--------------------
INSERT INTO usuario VALUES	('edgar4', 'edgar12', 'Empleado Conductor','Activo');
INSERT INTO usuario VALUES	('andru5', 'andru12', 'Empleado Conductor','Activo');
INSERT INTO usuario VALUES	('Camilo8', 'Camilo12', 'Empleado Conductor','Activo');
INSERT INTO usuario VALUES	('Alonso9', 'Alonso12', 'Empleado Conductor','Activo');
INSERT INTO usuario VALUES	('Jhon10', 'Jhon12', 'Empleado Conductor','Activo');
INSERT INTO usuario VALUES	('Claudia11', 'Claudia12', 'Empleado Conductor','Activo');
INSERT INTO usuario VALUES	('Jairo12', 'Jairo12', 'Empleado Conductor','Activo'); 

 
-- ////////////////// EMPLEADO SEDE PROCESOS /////////////----------------

INSERT INTO usuario VALUES	('dav', 'da', 'Administrador','Activo')  ;
INSERT INTO usuario VALUES	('Ferney6', 'Ferney12', 'Empleado Recepcion Granos','Activo') ;
INSERT INTO usuario VALUES	('Rodrigo7', 'rodrigo12', 'Empleado Recepcion Granos','Activo') ;
INSERT INTO usuario Values  ('jhon13','jhon13','Empleado Procesos Cerdo','Activo');

-- ////////////////// EMPLEADOS CONTROLES DE PROCESOS/CALIDAD /////////////----------------

insert into usuario values ('jeimy14','jeimy12','Empleado Control','Activo');
insert into usuario values ('cristian15','cristian12','Empleado Control','Activo');
insert into usuario values ('samuel16','samuel12','Empleado Control','Activo');
insert into usuario values ('steven17','steven12','Empleado Control','Activo');
 
update inventario set total=10 where inventario.cod_inventario=1

select*from usuario

CREATE TABLE empleado (
		Cod_empleado BIGINT NOT NULL,
    Cedula_empleado bigint not null,
		Nombre_empleado VARCHAR (30) NOT NULL,
		Cargo_empleado nvarchar (30) NOT NULL,
		direccion nvarchar (60) NOT NULL,
		Telefono_empleado BIGINT NOT NULL,
		correo_empleado nvarchar (30) NOT NULL,
		nombre_usuario nvarchar (90) NOT NULL,
		cod_sede BIGINT NOT NULL,
    estado varchar (9) not null,
		PRIMARY KEY (Cod_empleado),
		FOREIGN KEY (nombre_usuario) REFERENCES Usuario (nombre_usuario),
		FOREIGN KEY (cod_sede) REFERENCES sede (cod_sede)
	) ENGINE = INNODB;

insert into usuario VALUE('alejandro6','alejo12','Empleado Sembrado','Activo')

update empleado set empleado.nombre_usuario='andru5' where empleado.cod_empleado=1
INSERT INTO empleado VALUES (1,876545678,'Cristian Alexander Castro','Empleado Conductor','calle 24 n 84-23',54134632,'edgarca@hotmail.com','cristian15',1,'Activo'); 
INSERT INTO empleado VALUES (4,761237456,'Edgar Camilo Estrada Peña','Empleado Conductor','calle 24 n 84-23',54134632,'edgarca@hotmail.com','edgar4',2,'Activo');
INSERT INTO empleado VALUES (5,23465436,'Ferney Amado Gutierrez','Empleado Recepcion Granos','calle 10 n 84-23',24365412,'FerneyAmado1@hotmail.com','Ferney6',2,'Activo');
INSERT INTO empleado VALUES (6,242434524,'Alejandro Andres Riago Erraño','Empleado Sembrado','calle 24 n 84-23',353452342,'Alejandro@hotmail.com','alejandro6',1,'Activo');
INSERT INTO empleado VALUES (7,234652343,'Rodrigo Alberto Gomez Lopez','Empleado Recepcion Granos','calle 10 n 84-23',942346323,'RodigoLopez@hotmail.com','Rodrigo7',2,'Activo');
INSERT INTO empleado VALUES (8,234652343,'Camilo Aristisabal Pedraza','Empleado Conductor','calle 10 n 84-23',13123213,'Aristisabal@hotmail.com','Camilo8',3,'Activo');
INSERT INTO empleado VALUES (9,234652343,'Alonso Alfonso ','Empleado Conductor','calle 10 n 84-23',131223213,'Alonso@hotmail.com','Alonso9',4,'Activo');
INSERT INTO empleado VALUES (10,234652343,'Jhon Alfredo Peña Pulecio','Empleado Conductor','calle 10 n 84-23',131223213,'Jhon@hotmail.com','Jhon10',5,'Activo');
INSERT INTO empleado VALUES (11,6543423423,'Claudia Alejandra Rodriguez','Empleado Conductor','calle 10 n 84-23',1313213,'Claudia@hotmail.com','Claudia11',5,'Activo');
INSERT INTO empleado VALUES (12,9814353461,'Jairo Camilo Beltran Gomez ','Empleado Conductor','calle 10 n 84-23',131223213,'Jairo@hotmail.com','Jairo12',5,'Activo');
insert into empleado values (13,2565423534,'Jhon Andrual Gomez Estrada','Empleado Procesos Cerdo','carrera 43 n 95 - 23',23434522,'jhon13@hotmail.com','jhon13',5,'Activo');
insert into empleado values (14,122354362,'jeimy  Aveyaneda Gimenez','Empleado Control','carrera 1 n 95 - 23',76534232,'jeimy14@hotmail.com','jeimy14',1,'Activo');                       
insert into empleado values (15,6532645645,'Cristian Alexander Burgos ','Empleado Control','carrera 6 n 95 - 23',3247452,'cristian15@hotmail.com','cristian15',2,'Activo');
insert into empleado values (16,2357453235,'Samuel Alejandro Lopez ','Empleado Control','carrera 43 n 95 - 23',234622,'samuel16@hotmail.com','samuel16',3,'Activo');
insert into empleado values (17,327345326,'Steven Rincon Velez','Empleado Control','carrera 5 n 95 - 23',43531513,'steven17@hotmail.com','steven17',4,'Activo');


insert into empleado values (20,98765436,'gabriel garcia marquez','Empleado Crianza','asd 34 sd34',3456454,'gabriel@hotmail.com','gabriel20',3,'Activo')

update empleado set cod_sede=3 where empleado.Cod_empleado=20;



CREATE TABLE proveedor (
	runt_proveedor BIGINT PRIMARY KEY,
	nombre_proveedor VARCHAR (20) NOT NULL,
  nombre_encargado nchar(40) not null,
	Direccion_proveedor nvarchar (40) NOT NULL,
	telefono_proveedor BIGINT NOT NULL
) ENGINE = INNODB;

 

CREATE TABLE viaje (
	cod_viaje BIGINT,
	salida_viaje nvarchar (200) NOT NULL,
	destino nvarchar (200) NOT NULL,		
estado_viaje VARCHAR(10),
	PRIMARY KEY (cod_viaje) 
) ENGINE = INNODB; 

CREATE TABLE pedido_compra(
	cod_pedido_compra BIGINT not null,
	estado nvarchar(20) NOT NULL,
	total BIGINT NOT NULL,
	fecha nvarchar(20) NOT NULL,
	cantidad BIGINT NOT NULL,
	runt_proveedor BIGINT NOT NULL, 
estado_compra varchar (10) not null,
Cod_empleado bigint not null,
	PRIMARY KEY (cod_pedido_compra),
	FOREIGN KEY (runt_proveedor) REFERENCES proveedor (runt_proveedor), 
 FOREIGN KEY (Cod_empleado) REFERENCES empleado (Cod_empleado)
) ENGINE = INNODB;

insert into viaje values (1,'Planta Sembrado','Planta Recepcion de Granos','Realizado');
insert into viaje values (2,'Planta Recepcion de Granos','Planta Crianza','Realizado');
insert into viaje values (3,'Planta Crianza','Planta Sacrificio','Realizado');
insert into viaje values (4,'Planta Sacrificio','Planta Procesos Cerdo','Realizado');
insert into viaje values (5,'Planta Procesos Cerdo','Sede Bosa','Realizado');
insert into viaje values (6,'Planta Procesos Cerdo','Sede Cedritos','Realizado');
 
 


create table camion
(
placa_camion nvarchar (8),
cod_empleado bigint not null,
cod_viaje bigint not null,
PRIMARY key (placa_camion),
foreign key  (cod_empleado)references empleado (cod_empleado),
foreign key  (cod_viaje)references  viaje (cod_viaje)
)ENGINE = INNODB;


insert into camion values ('slj926',1,1);
insert into camion values ('asd432',4,2);
insert into camion values ('svb252',6,3);
insert into camion values ('awb183',9,4) ;
insert into camion values ('rhy387',8,5); 
insert into camion values ('meus628',11,6);

delete from camion where camion.placa_camion='ruaw173'

CREATE TABLE grupo (
		cod_grupo BIGINT,
		Descripcion_grupo nvarchar (100) NOT NULL,
		cantidad BIGINT NOT NULL,
		estado nvarchar (20) NOT NULL,
alimentacion char(10) not null, -- 'Realizado' 'En Espera'
		PRIMARY KEY (cod_grupo)
	)
 


 CREATE TABLE cerdo (
				cod_cerdo BIGINT,
				estado_cerdo nvarchar (20) NOT NULL,
				descripcion_cerdo nvarchar (100) NOT NULL,
				Genero_cerdo VARCHAR (3) NOT NULL,
				fecha_nacimiento nvarchar (40) NOT NULL,
				cod_grupo BIGINT NOT NULL,
				PRIMARY KEY (cod_cerdo),
				FOREIGN KEY (cod_grupo) REFERENCES grupo (cod_grupo)
			) ENGINE = INNODB;


create table cerdo_viaje(
cod_cerdo_viaje bigint AUTO_INCREMENT,
cod_cerdo bigint not null,
cod_viaje bigint not null,
fecha_viaje nchar (20),
PRIMARY KEY (cod_cerdo_viaje),
foreign key(cod_cerdo) references cerdo (cod_cerdo),
foreign key(cod_viaje) references viaje (cod_viaje)
)ENGINE = INNODB;
 
 

create table mortalidad (
cod_muerte bigint not null,
cod_cerdo bigint not null,
fecha_muerte nchar (10) not null,
primary key (cod_muerte),
foreign key (cod_cerdo) references cerdo (cod_cerdo)
)ENGINE = INNODB;
  

-- //////////// MAIN MODULE CRIANZA /////////// 

UPDATE grupo sET cantidad = 0 WHERE 	cod_grupo = 66


 -- Insert grupos in database;
	SELECT 		*	FROM		grupo
	WHERE		cod_grupo = 1;

 UPDATE grupo	SET cantidad = 2
	WHERE		cod_grupo = 1;

 INSERT INTO grupo	VALUES (1,'Grupo Cerdos numero 1 Machos',2,'disponible','Realizado') ;
INSERT INTO grupo VALUES 	(2,'Grupo Cerdos numero 2 Hembras',1,'disponible','Realizado');
INSERT INTO grupo VALUES (3,'Grupo Cerdos numero 3  Machos',0,'disponible','Realizado');
 INSERT INTO grupo VALUES	(	4,'Grupo Cerdos numero 4 Hembras',0,'disponible','Realizado');
INSERT INTO grupo VALUES	(		5,		'Grupo Cerdos numero 5  Machos',		0,		'disponible','Realizado'	);
INSERT INTO grupo VALUES 	(		6,		'Grupo Cerdos numero 6  Hembras',		0,		'disponible','Realizado'	);
 INSERT INTO grupo VALUES	(		7,		'Grupo Cerdos numero 7  Machos',		0,		'disponible','Realizado'	);
 INSERT INTO grupo VALUES (		8,		'Grupo Cerdos numero 8 Hembras',		0,		'disponible','Realizado');
INSERT INTO grupo VALUES	(		9,		'Grupo Cerdos numero 9  Machos',		0,		'disponible','Realizado'	);
 INSERT INTO grupo VALUES	(		10,		'Grupo Cerdos numero 10 Hembras',		0,		'disponible','Realizado'	);
 INSERT INTO grupo VALUES	(		11,		'Grupo Cerdos numero 11 Machos',		0,		'disponible','Realizado'	) ;
 INSERT INTO grupo VALUES	(		12,		'Grupo Cerdos numero 12 Hembras',		0,		'disponible','Realizado'	) ;
 INSERT INTO grupo VALUES	(		13,		'Grupo Cerdos numero 13 Machos',		0,		'disponible','Realizado'	) ;
 INSERT INTO grupo VALUES	(		14,		'Grupo Cerdos numero 14 Hembras',		0,		'disponible','Realizado'	) ;
 INSERT INTO grupo VALUES	(		15,		'Grupo Cerdos numero 15 Machos',		0,		'disponible','Realizado'	) ;
 INSERT INTO grupo VALUES	(		16,		'Grupo Cerdos numero 16 Hembras',		0,		'disponible','Realizado'	) ;
 INSERT INTO grupo VALUES	(		17,		'Grupo Cerdos numero 17 Machos',		0,		'disponible','Realizado'	) ;
 INSERT INTO grupo VALUES	(		18,		'Grupo Cerdos numero 18 Hembras',		0,		'disponible','Realizado'	) ;
 INSERT INTO grupo VALUES	(		19,		'Grupo Cerdos numero 19 Machos',		0,		'disponible','Realizado'	) ;
 INSERT INTO grupo VALUES	(		20,		'Grupo Cerdos numero 20 Hembras',		0,		'disponible','Realizado'	) ;


 INSERT INTO grupo VALUES	(		21,		'Grupo Cerdos numero 21 Hembras',		0,		'disponible' ,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		22,		'Grupo Cerdos numero 22 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		23,		'Grupo Cerdos numero 23 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		24,		'Grupo Cerdos numero 24 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		25,		'Grupo Cerdos numero 25 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		26,		'Grupo Cerdos numero 26 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		27,		'Grupo Cerdos numero 27 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		28,		'Grupo Cerdos numero 28 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		29,		'Grupo Cerdos numero 29 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		30,		'Grupo Cerdos numero 30 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		31,		'Grupo Cerdos numero 31 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		32,		'Grupo Cerdos numero 32 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		33,		'Grupo Cerdos numero 33 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		34,		'Grupo Cerdos numero 34 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		35,		'Grupo Cerdos numero 35 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		36,		'Grupo Cerdos numero 36 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		37,		'Grupo Cerdos numero 37 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		38,		'Grupo Cerdos numero 38 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		39,		'Grupo Cerdos numero 39 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		40,		'Grupo Cerdos numero 40 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		41,		'Grupo Cerdos numero 41 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		42,		'Grupo Cerdos numero 42 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		43,		'Grupo Cerdos numero 43 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		44,		'Grupo Cerdos numero 44 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		45,		'Grupo Cerdos numero 45 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		46,		'Grupo Cerdos numero 46 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		47,		'Grupo Cerdos numero 47 Hembras',		0,		'disponible','Realizado'		) ;
 INSERT INTO grupo VALUES	(		48,		'Grupo Cerdos numero 48 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		49,		'Grupo Cerdos numero 49 Hembras',		0,		'disponible'	,'Realizado'	) ;
 INSERT INTO grupo VALUES	(		50,		'Grupo Cerdos numero 50 Hembras',		0,		'disponible'	,'Realizado'	) ; 

-- Grupos de Cerdos HENNFERMOS y aislados
insert into grupo values (51,'Grupo Cerdo ENFERMO',0,'disponible','Realizado');
insert into grupo values (52,'Grupo Cerdo ENFERMO',0,'disponible','Realizado');
insert into grupo values (53,'Grupo Cerdo ENFERMO',0,'disponible','Realizado');
insert into grupo values (54,'Grupo Cerdo ENFERMO',0,'disponible','Realizado');
insert into grupo values (55,'Grupo Cerdo ENFERMO',0,'disponible','Realizado');

-- Grupos Cerdos Monta
insert into grupo values (56,'Grupo Para Montas',0,'disponible','Realizado');
insert into grupo values (57,'Grupo Para Montas',0,'disponible','Realizado');
insert into grupo values (58,'Grupo Para Montas',0,'disponible','Realizado') ;      -- MAXIMO 2 CERDOS
insert into grupo values (59,'Grupo Para Montas',0,'disponible','Realizado');
insert into grupo values (60,'Grupo Para Montas',0,'disponible','Realizado');


-- grupo marranas  Gestadas

insert into grupo values (61,'Grupo Marranas en Gestacion',0,'disponible','Realizado');
insert into grupo values (62,'Grupo Marranas en Gestacion',0,'disponible','Realizado');
insert into grupo values (63,'Grupo Marranas en Gestacion',0,'disponible','Realizado');
insert into grupo values (64,'Grupo Marranas en Gestacion',0,'disponible','Realizado');
insert into grupo values (65,'Grupo Marranas en Gestacion',0,'disponible','Realizado');


-- this group is ONLY for the pigs that are going to be SACRIFICADOS and it only can have 25 PIGS
insert into grupo values (66,'Grupo Cerdos A Sacrificar',0,'disponible');


select*from grupo;
-- incert cerdos in DATABASE
	INSERT INTO cerdo VALUES	(1,'desarrollo','cerdo nacio en buen estado','M','19/05/2013',1) ;
INSERT INTO cerdo	VALUES(2,'desarrollo','cerdo nacio en buen estado','M','19/05/2013',1);
 INSERT INTO cerdo	VALUES(3,'desarrollo','cerdo nacio en buen estado','H','19/05/2013',2);

 SELECT			*		FROM
			

create table parto(
cod_parto bigint auto_increment,
cod_cerdo bigint,
cantdad bigint,
fecha nchar (30),
primary key (cod_parto),
foreign key (cod_cerdo) references cerdo (cod_cerdo)
) ENGINE = INNODB;

select COUNT(cod_cerdo) from cerdo;
select COUNT(cod_grupo) from grupo;

CREATE TABLE control (
	cod_control BIGINT NOT NULL,
	tipo_control nvarchar (30) NOT NULL,
	Descripcion_control nvarchar (200) NOT NULL,
	PRIMARY KEY (cod_control)
) ENGINE = INNODB;

 
 CREATE TABLE grupo_control (
	cod_grupo_control BIGINT AUTO_INCREMENT,
	cod_cerdo BIGINT NOT NULL,
	cod_control BIGINT NOT NULL,
	peso BIGINT NOT NULL,
fecha nchar (20)not null,
	PRIMARY KEY (cod_grupo_control),
	FOREIGN KEY (cod_control) REFERENCES control (cod_control),
	FOREIGN KEY (cod_cerdo) REFERENCES cerdo (cod_cerdo)
) ENGINE = INNODB;
 
 
  CREATE TABLE tratamiento (
		cod_tratamiento BIGINT NOT NULL,
		nombre_tratamiento nchar(40) NOT NULL,
		costo_tratamiento BIGINT NOT NULL,
		tipo_tratamiento nvarchar (50) NOT NULL,
		descripcion nvarchar (200),
		PRIMARY KEY (cod_tratamiento)
	) ENGINE = INNODB;

insert into tratamiento values (1,'Tratamiento Colera',60000,'Aislamiento','Avisar al MAG-FOR para controlar la propagación.
No tratarlos con ningún medicamento')
 

CREATE TABLE vacuna (
	cod_vacuna BIGINT NOT NULL,
Nombre_Vacuna nchar (30) not null,
	tipo_vacuna nvarchar (50) NOT NULL,
	costo_vacuna BIGINT NOT NULL,	
	descripcion nvarchar (200),
	PRIMARY KEY (cod_vacuna)
) ENGINE = INNODB;



CREATE TABLE historia_clinica (
	cod_historiaClinica BIGINT NOT NULL,
	cod_cerdo BIGINT NOT NULL,
	cod_tratamiento BIGINT NOT NULL,
	cod_vacuna BIGINT NOT NULL,
cod_grupoEnfermo bigint not null,
Fecha nchar (30) not null,
	PRIMARY KEY (cod_historiaClinica),
	FOREIGN KEY (cod_cerdo) REFERENCES cerdo (cod_cerdo),
	FOREIGN KEY (cod_tratamiento) REFERENCES tratamiento (cod_tratamiento),
	FOREIGN KEY (cod_vacuna) REFERENCES vacuna (cod_vacuna)
) ENGINE = INNODB;



CREATE TABLE Vacuna_Cerdo (
Cod_VacunaCerdo bigint not null auto_increment,
Cod_cerdo bigint not null,
cod_vacuna BIGINT NOT NULL,
fecha nchar (30) not null,
PRIMARY KEY (Cod_VacunaCerdo),
	FOREIGN KEY (Cod_cerdo) REFERENCES cerdo (Cod_cerdo),
	FOREIGN KEY (cod_vacuna) REFERENCES vacuna (cod_vacuna)
) ENGINE = INNODB;



select*from vacuna


insert into vacuna values (2,'Colibacilosis','Vacunacion',90000,'Es un enfermedad infecciosa y contagiosa, causada por la
bacteria Escherichia coli, que afecta a los lechones menores de 2 semanas');



insert into vacuna values (3,'Mastitis','Vacunacion',70000,'El síndrome es un conjunto de enfermedades que se
presentan al mismo tiempo,incluye la inflación de la glándula mamaria(mastitis), la del útero ( metritis) y la 
(falta de secreción de leche)');

insert into vacuna values (4,'Anemia ferropriva','Vacunacion',40000,'la principal causa de su aparición en porcinos
jóvenes, es que nacen con un aporte limitado de hierro, que es un nutriente que se requiere para la formación de la
hemoglobina sanguínea');


insert into vacuna values (5,'Tiriasisa','Vacunacion',110000,'La tiriasis es la enfermedad causada por piojos');
 
create table empleado_Vacuna
(
codEmpleado_Vacuna bigint not null,
Cod_empleado bigint not null,
cod_VacunaCerdo bigint not null,
PRIMARY KEY (codEmpleado_Vacuna),
FOREIGN KEY (Cod_empleado) REFERENCES empleado (Cod_empleado),
FOREIGN KEY (cod_VacunaCerdo) REFERENCES vacuna_cerdo (cod_VacunaCerdo)
) ENGINE = INNODB;
  


CREATE TABLE alimentacion_grupo (
	cod_alimentacion_grupo BIGINT auto_increment,
	cod_grupo BIGINT NOT NULL,
   cantidad bigint not null,
cod_empleado bigint not null,
	fecha nvarchar (30) NOT NULL,
	PRIMARY KEY (cod_alimentacion_grupo),
	FOREIGN KEY (cod_grupo) REFERENCES grupo (cod_grupo),
	FOREIGN KEY (cod_empleado) REFERENCES empleado (cod_empleado)
) ENGINE = INNODB; 
  




create table reproduccion(
CodReproduccion bigint,
Fecha_Reproduccion nchar (30) not null,
primary key (CodReproduccion)
) ENGINE = INNODB;
 


create table reproduccion_cerdo(
cod_Reproduccion_Cerdo bigint AUTO_INCREMENT,
CodReproduccion bigint,
cod_cerdo bigint ,
cod_cerdoHembra bigint,
primary key(cod_Reproduccion_Cerdo),
foreign key (cod_cerdo) REFERENCES cerdo (cod_cerdo),
foreign key (CodReproduccion) REFERENCES reproduccion (CodReproduccion)
)ENGINE = INNODB;
  
-- ------------------------------------------------------------------------------------------------------------------------------------------ -- --
-- ---------------- -- -- RECORDATORIO: dependiendo del proceso se produce comida de cerdo que se lleva a la planta para dar de comer al mismo
-- ------------------------------------------------------------------------------------------------------------------------------------------ -- --

create table producto_viaje
(	cod_producto_viaje bigint auto_increment,
cod_producto bigint not null,
cod_viaje bigint not null,
PRIMARY KEY (cod_producto_viaje),
carga bigint not null,
fecha nchar (20) not null,
	FOREIGN KEY (cod_producto) REFERENCES producto (cod_producto),
foreign key (cod_viaje) references viaje (cod_viaje)
) ENGINE = INNODB;


create table control_viaje
(
cod_control_viaje bigint auto_increment,
cod_viaje bigint not null,
cod_control bigint not null,
cantidad_llegada bigint not null,
descripcionControl_viaje nchar (200) not null,
cod_empleado bigint not null,
primary key (cod_control_viaje),
foreign key (cod_viaje) references viaje (cod_viaje),
foreign key (cod_control) references control(cod_control),
foreign key (cod_empleado) references empleado(cod_empleado)
) ENGINE = INNODB;
 
  

-- CONTROL DE LOS PROCESOS REALIZADOS
CREATE TABLE proceso (
	cod_proceso BIGINT NOT NULL,
	nombre_proceso nvarchar (50) NOT NULL,	
	descripcion_proceso nvarchar (200) NOT NULL, 
	PRIMARY KEY (cod_proceso)
) ENGINE = INNODB; 


insert into proceso values (1,'Sembrado','Se ciembran las semillas en los cultivos de Forma uniforme y continua por medio de una maquinaria');
insert into proceso values (2,'regado','Por medio de la Maquinaria de Riego Uniforme Los campos reciven la cantidad adecuada de agua');
insert into proceso values (3,'Recoleccion','Recolecte las semillas una vez han alcanzado 10 Regadas Por medio de la Maquinaria');

insert into proceso values (4,'Lavado','Los insumos son Lavados evitando asi parasitos externos');
insert into proceso values (5,'Desparacitacion','Por medio de la maquinaria y quimicos los insumos son desparacitados contra todo');
insert into proceso values (6,'Mezclado','Una vez Se tiene un insumo puro se Mezcla y se genera el concentrado');
insert into proceso values (7,'Raspado Cerdo','Eliminacion del cuero la piel y las pezuñas');
insert into proceso values (8,'Aturdimiento Eléctrico ','por medio de la maquinaria de aturdicion el cerdo es electrocutado rapida y sin dolor');
insert into proceso values (9,'Maquina despellejadora mecánica','Despellejadora de cerdos');
insert into proceso values (10,'Empacadora mecanica','Este proceso esta diseñado para empacar los productos de los cerdos en bolsas plasticas listas para la venta');


-- MAQUINARIA Y MANTENIMIENTOS
CREATE TABLE maquina (
	cod_maquina BIGINT NOT NULL,
	nombre_maquina nvarchar (30),
	descripcion_maquina nvarchar (200),
	cod_proceso BIGINT NOT NULL,
estado nchar(50) not null,
	PRIMARY KEY (cod_maquina),
	FOREIGN KEY (cod_proceso) REFERENCES proceso (cod_proceso)
) ENGINE = INNODB;


select*from control
-- maquinaria Sembrado
insert into maquina values (1,'Maquina Sembrado','Por medio de la Maquinaria de Sembrado Podra Sembrar Las Semillas De Forma Uniforme Y Constante En Un Espacio Determinado.',1,'Activa');
insert into maquina values (2,'Maquina Regado','Por medio de la Maquinaria de Riego Uniforme Los campos reciven la cantidad adecuada de agua',2,'Activa');
insert into maquina values (3,'Maquina Recoleccion','Por medio de la Maquinaria de Recoleccion podra Guardar uniformemente las semillas De un Espacio Espesifico',3,'Activa');

-- maquinaria Resepcion granos
insert into maquina values (4,'Maquina Lavado','Con la ayuda de mangeras a presion la maquina limpia las impuresas externas de los insumos',4,'Activa');
insert into maquina values (5,'Maquina Desparacitacion','La maquina utiliza quimicos para separar las semillas y desparacitarlas internamente',5,'Activa');
insert into maquina values (6,'Maquina Mezclado','La maquina se encarga de mezclar y unir los insumos para generar el concentrado final',6,'Activa');

-- maquinaria sacrificio
 insert into maquina values (7,'Maquina Raspado Cerdo','Los cerdos por medio de la maquinaria son procesados para eliminar el cuero la piel y las pezuñas',7,'Activa');
insert into maquina values (8,'Maquina Aturdimiento','Por medio de Esta maquina los cerdos son electrocutados para garantizar una muerte rapida y segura',8,'Activa');
insert into maquina values (9,'Maquina despellejadora ','Esta maquina despellega los cerdos con poderasa cuchillas',9,'Activa');


-- maquinaria procesos cerdo
insert into maquina values (10,'Maquina Empacadora','Guarda automaticamente los productos en bolsas plasticas',10,'Activa')



CREATE TABLE producto_proceso (
	cod_producto_proceso BIGINT auto_increment,
	cod_proceso BIGINT NOT NULL,
	cod_producto BIGINT NOT NULL,
cantidad bigint not null,
	PRIMARY KEY (cod_producto_proceso),
	FOREIGN KEY (cod_proceso) REFERENCES proceso (cod_proceso),
	FOREIGN KEY (cod_producto) REFERENCES producto (cod_producto)
) ENGINE = INNODB;


create TABLE empleado_proceso (
	cod_empleado_proceso BIGINT AUTO_INCREMENT, 
	cod_empleado BIGINT NOT NULL,
cod_maquina bigint not null,
fecha_proceso nvarchar (30) not null,
estadoControl nchar (30) not null,
Descripcion_procesoRealizado nchar (200) not null, 
	PRIMARY KEY (cod_empleado_proceso), 
	FOREIGN KEY (cod_empleado) REFERENCES empleado (cod_empleado),
FOREIGN KEY (cod_maquina) REFERENCES maquina (cod_maquina)
) ENGINE = INNODB;

describe proceso_control
CREATE TABLE proceso_control (
	cod_proceso_control BIGINT  auto_increment,
	cod_control BIGINT NOT NULL,
	fecha_proceso_control nvarchar (30) NOT NULL,
	descripcion_proceso_control nvarchar (200) NOT NULL,  
cod_empleado bigint not null,
cod_empleado_proceso bigint not null, 
	PRIMARY KEY (cod_proceso_control),
	FOREIGN KEY (cod_control) REFERENCES control (cod_control),
FOREIGN KEY (cod_empleado) REFERENCES empleado (cod_empleado),
FOREIGN KEY (cod_empleado_proceso) REFERENCES empleado_proceso (cod_empleado_proceso)
) ENGINE = INNODB;   


CREATE TABLE mantenimiento (
	cod_mantenimiento BIGINT NOT NULL,
	descripcion_mantenimiento nvarchar (200) NOT NULL,
	estado_maquina nvarchar (30) NOT NULL,
	precio BIGINT NOT NULL,
	fecha_mantenimiento nvarchar (30) NOT NULL,
	cod_empleado BIGINT NOT NULL,
	PRIMARY KEY (cod_mantenimiento),
	FOREIGN KEY (cod_empleado) REFERENCES empleado (cod_empleado)
) ENGINE = INNODB;

CREATE TABLE mantenimiento_maquina (
	cod_mantenimiento_maquina BIGINT NOT NULL,
	cod_maquina BIGINT NOT NULL,
	cod_mantenimiento BIGINT NOT NULL,
	PRIMARY KEY (cod_mantenimiento_maquina),
	FOREIGN KEY (cod_maquina) REFERENCES maquina (cod_maquina),
	FOREIGN KEY (cod_mantenimiento) REFERENCES mantenimiento (cod_mantenimiento)
) ENGINE = INNODB;
 
-------------------------------------------------------------------------------------------------------- -- --
------------MODULOS WEB --------------------------------------------------------------
-------------------------------------------------------------------------------------------------------- -- --

  
create table cliente
(
cod_cliente BIGINT,
nombre varchar (50) not null,
email nchar(30) not null,
cedula bigint,
ciudad varchar (20) not null,
telefono bigint,
direccion nchar (40) not null,
estado varchar (15) not null,
nombre_usuario nchar(20) not null,
primary key (cod_cliente),
foreign key (nombre_usuario)references usuario (nombre_usuario)
)ENGINE = INNODB;

  create table factura
(
cod_factura bigint,
fecha nchar (10) not null, 
cod_cliente bigint,
estado varchar(10),
primary key (cod_factura), 
foreign key (cod_cliente)references cliente (cod_cliente)
)ENGINE = INNODB;



create table producto_Factura
(
cod_producto_factura bigint auto_increment,
cod_producto bigint,
cod_factura bigint,
cantidad bigint,
primary key (cod_producto_factura), 
foreign key (cod_producto)references producto (cod_producto),
foreign key (cod_factura)references factura (cod_factura)
)ENGINE = INNODB;
 

create table venta
(
cod_venta bigint auto_increment,
cod_empleado bigint,
cod_cliente bigint,
fecha_venta nchar(10),
primary key (cod_venta), 
foreign key (cod_empleado)references empleado (cod_empleado),
foreign key (cod_cliente)references cliente (cod_cliente)
)ENGINE = INNODB;


alter table venta add  not null


-- consult cerdo by codigo
DELIMITER // 
CREATE PROCEDURE ConsultCerdoBYcodigo (IN cod BIGINT)
BEGIN
	SELECT		*	FROM		cerdo
	WHERE		cod_cerdo = cod ;
	END
//
 CALL ConsultCerdoBYcodigo(1)


-- Consult the amount of pigs from a group

DELIMITER //
 CREATE PROCEDURE ConsultTheAmountOfAgroup (IN codGroup BIGINT)
BEGIN
	SELECT	cantidad	as 'Cantidad' FROM grupo 	WHERE		cod_grupo = codGroup;
	END
//
call ConsultTheAmountOfAgroup(2)


-- consult cerdo by codigo
DELIMITER //
 CREATE PROCEDURE ConsultTheGroupOfAThePig (IN codCerdo BIGINT)
BEGIN
	SELECT	cod_grupo	as 'Codigo' FROM cerdo 	WHERE		cod_cerdo = codCerdo;
	END// 

CALL ConsultTheGroupOfAThePig (3);




-- consultar los grupos para cerdos ENFERMOS

DELIMITER // 
CREATE PROCEDURE ConsultGroupsForSickPigs ()
BEGIN
	SELECT cod_grupo as 'Codigo', Descripcion_grupo as 'Descripcion Grupo', cantidad,estado	FROM 		grupo
	WHERE		Descripcion_grupo = 'Grupo Cerdo ENFERMO';
	END  //
 
-- Select from grupo BY codigo
DELIMITER //
 CREATE PROCEDURE ConsultGrupoBYCOD (IN codgrupo BIGINT)
BEGIN	SELECT		*	FROM		grupo	WHERE		cod_grupo = codgrupo ;
	END// 

call ConsultGrupoBYCOD(51)


-- update table grupo when the ammount is full set the CANTIDAD PLUS ONE
DELIMITER //
 CREATE PROCEDURE UpdateGRUPOplus1 (iN cantidad BIGINT,IN codgrupo BIGINT)
BEGIN
	uPDATE grupo SET cantidad = cantidad
WHERE 	cod_grupo = codgrupo ;
END// 

call UpdateGRUPOplus1(2,4)

-- update table grupo substract one to the  amount 
DELIMITER //
create PROCEDURE UpdateGRUPOsubstract1 (iN amount BIGINT,IN codgrupo BIGINT)
BEGIN
UPDATE grupo SET cantidad = amount
WHERE 	cod_grupo = codgrupo ;
END// 

call UpdateGRUPOsubstract1(0,5)
 


-- update table grupo when the ammount is full set the ESTADO to OCUPADO
DELIMITER //
 CREATE PROCEDURE UpdateGRUPOestadoOCUPADO (IN estado VARCHAR (55), IN codgrupo BIGINT)
BEGIN
	UPDATE grupo SET estado = estado
WHERE 	cod_grupo = codgrupo ;
END
//

 -- consult the disponible groups
DELIMITER // 
CREATE PROCEDURE ConsultGruposDisponibles ()
BEGIN
	SELECT *	FROM		grupo
	WHERE		grupo.estado = 'disponible' ;
	END//

 -- consult groups ocupados
DELIMITER //
 CREATE PROCEDURE ConsultGruposOCUPADOS ()
BEGIN
	SELECT	*	FROM grupo WHERE grupo.estado = 'ocupado' ;
	END
//

 UPDATE grupo SET estado = 'disponible' WHERE	cod_grupo = 3;
 
SELECT cerdo.Genero_cerdo from cerdo where cod_cerdo = 2;
 
 

-- Storage procedure to insert a new cerdo
DELIMITER //
 CREATE PROCEDURE InserNEWcerdo (
IN cod_cerdo BIGINT,
 IN estado_cerdo nchar (20),
 IN descripcion_cerdo nchar (100),
 IN Genero_cerdo VARCHAR (20),
 IN fecha_nacimiento nchar (20),
 IN cod_grupo BIGINT)
BEGIN
	INSERT INTO cerdo VALUES	(
		cod_cerdo,
		estado_cerdo,
		descripcion_cerdo,
		Genero_cerdo,
		fecha_nacimiento,
		cod_grupo	) ;
END
//

 -- Storage procedure to consult the code of the pig to show in the form so the user doesnt have to choose one
DELIMITER // 
CREATE PROCEDURE ConsultCodCerdoTOSHOW ()
BEGIN
	SELECT*	FROM cerdo	ORDER BY	cod_cerdo DESC LIMIT 1;
END
//
-- Storage procedure to consult the last code of the tratamiento to show in the form so the user doesnt have to choose one
	DELIMITER //
 CREATE PROCEDURE ConsultCodTratamientoTOshow ()
 BEGIN
	SELECT*	FROM tratamiento ORDER BY cod_tratamiento DESC	LIMIT 1 ;	
END
// 

CALL ConsultCodTratamientoTOshow () 



-- Storage procedure to consult the last code of the tratamiento to show in the form so the user doesnt have to choose one
	DELIMITER //
 CREATE PROCEDURE ConsultCodVacunaTOshow ()
 BEGIN
	SELECT*	FROM vacuna ORDER BY cod_vacuna DESC	LIMIT 1 ;	
END
// 

CALL ConsultCodVacunaTOshow () 



-- Storage procedure to consult the last code of the HISTORIA CLINICA to show in the form so the user doesnt have to choose one
	DELIMITER //
 CREATE PROCEDURE ConsultHistoriaClinicaTOSHOW ()
 BEGIN
	SELECT*	FROM historia_clinica ORDER BY cod_historiaClinica DESC	LIMIT 1 ;	
END
// 

CALL ConsultHistoriaClinicaTOSHOW () 

select*from historia_clinica

 

-- Storage procedure to Insert into tratamiento
	DELIMITER //
 CREATE PROCEDURE InsertNewTratamiento (in cod bigint,in nombre nchar(50),in tipo nchar (50),in descrip nchar (200))
 BEGIN
	insert into tratamiento values (cod,nombre,tipo,descrip);
END
// 


select*from tratamiento
 


-- Storage procedure to Insert into Vacuna
	DELIMITER //
 CREATE PROCEDURE InsertNewVacuna (in cod bigint,in tipo nchar (50),in Costo bigint,in descrip nchar (200),in nombre nchar(50))
 BEGIN
	insert into vacuna values (cod,tipo,Costo,descrip,nombre);
END
//
 


-- Storage procedure to Consult the LAST registered alimentacion_grupo
delimiter //
create procedure ConsultTheLastAlimentacionOfAGroup ()
begin
select * from alimentacion_grupo
order by alimentacion_grupo.fecha DESC limit 1;
END// 

call ConsultTheLastAlimentacionOfAGroup()


-- Storage procedure to Consult The most used estado by the pigs of an especific group
	DELIMITER //
  CREATE PROCEDURE ConsultMODAdel (in cod_grupo BIGINT)
BEGIN
SELECT DISTINCT cerdo.estado_cerdo from grupo inner join cerdo on cerdo.cod_grupo=grupo.cod_grupo where grupo.cod_grupo=cod_grupo
group by cerdo.estado_cerdo
order by count(cerdo.estado_cerdo) DESC;
END
//

call ConsultMODAdel(1)

 grupo.alimentacion
-- Storage procedure to Insert into ALIMENTACION_GRUPO
	DELIMITER //
  CREATE PROCEDURE InsertNewAlimentacionGrupo (in cod_grupo BIGINT,in cantidad bigint,in empleado bigint,in date nchar(10))
BEGIN
	insert into alimentacion_grupo values (null,cod_grupo,cantidad,empleado,date);
END
//
 
describe alimentacion_grupo 
 



-- Storage procedure to Consult the groups that havent had a ALIMENTO in the current date
	DELIMITER //
  create PROCEDURE ConsultGroupsWithLackOfALIMENTO ()
BEGIN
	select grupo.cod_grupo,grupo.cantidad from grupo where grupo.alimentacion='En Espera' and grupo.cantidad>0;
END
//
call ConsultGroupsWithLackOfALIMENTO();


-- Storage procedure to Insert into Historia_Medica
	DELIMITER //
 CREATE PROCEDURE InsertNewHistoria_Medica (in cod bigint,in cod_cerdo bigint, in cod_tratamiento bigint,in cod_vacuna bigint,in cod_grupoEnfermo bigint,in fecha nchar(20))
 BEGIN
	insert into historia_clinica values (cod,cod_cerdo,cod_tratamiento,cod_vacuna,cod_grupoEnfermo,fecha);
END
//
call InsertNewHistoria_Medica(1,7,1,2,51,'12/11/2013')

 

-- Storage procedure to Insert into Historia_Medica
	DELIMITER //
 CREATE PROCEDURE InsertNewMortalidad (in CodCerdo bigint,in fecha nchar(20))
 BEGIN
	insert into mortalidad values (null,CodCerdo,fecha);
END
//

call InsertNewMortalidad(7,'07/08/2013')
  
-- Storage procedure to Insert into Historia_Medica
	DELIMITER //
 create PROCEDURE ConsultMortalidadGRUPOtoGraphics (in DateFrom nchar(10),in DateTO nchar (10))
 BEGIN
	Select mortalidad.fecha_muerte,mortalidad.cod_cerdo from mortalidad 
where mortalidad.fecha_muerte>=DateFrom and mortalidad.fecha_muerte <=DateTO;
END
//
select*from mortalidad
 
call ConsultMortalidadGRUPOtoGraphics('2013/07/04','2013/08/08');




------------------------ -- TRIGGERS ----------------------------------------
-- ------------------------------------------------------------------------
-- ---------------------------------------------------------------------------
-- Update  GRUPO plus 1 when a CERDO is inserted ---------------------------
-- -------------------------------------------------------------------------
CREATE TRIGGER UpdateGRUPOplus1 AFTER INSERT ON cerdo FOR EACH ROW UPDATE grupo
SET cantidad = cantidad + 1
WHERE
	grupo.cod_grupo = new.cod_grupo; 



-- ---------------------------------------------------------------------------
-- Update  GRUPO substract 1 when the ESTADO_CERDO changes to "A SACRIFICAR"  
-- -------------------------------------------------------------------------
DELIMITER $$

CREATE TRIGGER UpdateGRUPOsubstract AFTER UPDATE ON cerdo FOR EACH ROW BEGIN
UPDATE grupo 
SET cantidad = cantidad -1
 WHERE grupo.cod_grupo = new.cod_grupo and new.estado_cerdo="A Sacrificar";

UPDATE grupo 
SET cantidad  = cantidad + 1
 WHERE grupo.cod_grupo = 66; 
 END;
$$

DELIMITER ;


update cerdo set cerdo.estado_cerdo ="desarrollo" where cerdo.cod_cerdo=2

update grupo set grupo.cantidad =0 where grupo.cod_grupo=66

UPDATE cerdo set cerdo.estado_cerdo = 'A Sacrificar' where cerdo.cod_cerdo=2
 
-- ------------------------------------------------------------------------------------------------------------------------
-- ----------------------------------------- EMPLEADO MODULO --------------------------------------------------------
-- ----------------------------------------------------------------------------------------------------------------------------
INSERT INTO empleado
VALUES
	(18,960105021,'david steven abril pulecio','Administrador','cra 82 f bis n 65 a 03',3202013366,'david.st_rock@hotmail.com','dav',1,'Activo');

-- Storage procedure to consult the code of the pig to show in the form so the user doesnt have to choose one
DELIMITER // 
CREATE PROCEDURE ConsultEmpleadoBYcod (IN Cod INT)
BEGIN
	SELECT	*	FROM empleado	WHERE		Cod_empleado = cod ;
	END// 

call ConsultEmpleadoBYcod(9)
-- Storage procedure to insert a new empleado

DELIMITER // 
CREATE PROCEDURE InserNEWempleado(
IN codempleado BIGINT,
in cedula bigint,
 IN nombreEmleado VARCHAR (30),
 IN cargoempleado nchar (100),
 IN direccion nchar (30),
 IN telefono BIGINT,
 IN correoempleado nchar (30),
 IN nombreusuario nchar (20),
 IN codsede BIGINT
)
BEGIN	INSERT INTO empleado VALUES
	(codempleado,cedula,nombreEmleado,cargoempleado,direccion,telefono,correoempleado,nombreusuario,codsede,'Activo');
END
// 
 
 -- Storage procedure to consult the code of the Employe to show in the form so the user doesnt have to choose one
	
DELIMITER // 
CREATE PROCEDURE ConsultEmpleadoTOSHOW ()
BEGIN	SELECT	*	FROM	empleado	ORDER BY Cod_empleado DESC LIMIT 1 ;
	END// 



 -- Storaged Procedure to fill the combo box with the Sedes of The company
	DELIMITER // 
CREATE PROCEDURE FillComboBoxSedeEmpleado ()
BEGIN	SELECT	nombre_sede	FROM		sede ;
	END//


 -- Storaged Procedure to Create a new usuario
DELIMITER // 
CREATE PROCEDURE inserNewUsuario (
IN usuario nchar (30),
 IN clave nchar (30),
 IN perfil nchar (30)
)
BEGIN
	INSERT INTO usuario VALUES(usuario, clave, perfil,'Activo') ;
END//

 

 -- Storage procedure to consult the EMPLOYES for eac SEDE
	
DELIMITER // 
CREATE PROCEDURE ConsultEmpleadoBYsede (IN Cod INT)
BEGIN
	SELECT
		empleado.Cod_empleado AS 'Empleado',
		empleado.Nombre_empleado AS 'Nombre',
		empleado.Cargo_empleado AS 'Cargo',
		empleado.Telefono_empleado AS 'telefono',
		empleado.nombre_usuario AS 'Usuario',
		sede.cod_sede AS 'N Sede ',
		sede.nombre_sede AS 'Sede'
	FROM		sede	INNER JOIN empleado ON sede.cod_sede = empleado.cod_sede
	WHERE		cod = empleado.cod_sede ;
	END// 

CALL ConsultEmpleadoBYsede (1);

-- Storage procedure to consult the EMPLOYES for eac SEDE by the name of the sede
DELIMITER // 
CREATE PROCEDURE ConsultEmpleadoBYnombreSede (IN NomSede nchar(30))
BEGIN
	SELECT
		empleado.Cod_empleado AS 'Empleado',
		empleado.Nombre_empleado AS 'Nombre',
		empleado.Cargo_empleado AS 'Cargo',
		empleado.Telefono_empleado AS 'telefono',
		empleado.nombre_usuario AS 'Usuario',
		sede.cod_sede AS 'N Sede ',
		sede.nombre_sede AS 'Sede'
	FROM		sede	INNER JOIN empleado ON sede.cod_sede = empleado.cod_sede
	WHERE		NomSede = sede.nombre_sede ;
	END//

 CALL ConsultEmpleadoBYnombreSede ('Planta Sembrado');

-- Consult Empleado by the input user in the login

DELIMITER // 
CREATE PROCEDURE ConsultEmpleadoBYUserLogIn (IN NomUser nchar(30))
BEGIN
	SELECT	empleado.*	FROM	empleado
	WHERE		empleado.nombre_usuario = NomUser ;
	END// 

CALL ConsultEmpleadoBYUserLogIn ('dav') 


-- Consult Empleado by the input user in the login

DELIMITER // 
CREATE PROCEDURE ConsultEmployeebySedeActivos (IN CodSede bigint)
BEGIN
	SELECT	empleado.cod_empleado, empleado.Nombre_empleado , empleado.Cargo_empleado , empleado.direccion,empleado.Telefono_empleado ,empleado.correo_empleado , empleado.nombre_usuario  
FROM	empleado inner join usuario on  empleado.nombre_usuario = usuario.nombre_usuario where usuario.estado='Activo' and empleado.cod_sede =CodSede;
END// 

CALL ConsultEmployeebySedeActivos (1) 
 



-- Consult the process that an employee has done

DELIMITER // 
CREATE PROCEDURE ConsultProcesosDeUnEmpleado (IN CodEmployee bigint)
BEGIN
	SELECT empleado.Nombre_empleado as 'Nombre', 	empleado.Cedula_empleado as 'Cedula', empleado.Telefono_empleado as 'Telefono',
empleado.estado ,proceso.nombre_proceso as 'proceso',  empleado_proceso.fecha_proceso as 'fecha',
empleado_proceso.Descripcion_procesoRealizado as 'Descripcion Del Proceso',
maquina.nombre_maquina as 'Maquina Usada'
from empleado inner join empleado_proceso on empleado_proceso.cod_empleado= empleado.cod_empleado
 inner join maquina on maquina.cod_maquina= empleado_proceso.cod_maquina
inner join proceso on maquina.cod_proceso = proceso.cod_proceso where empleado.cod_empleado=CodEmployee;
END// 

CALL ConsultProcesosDeUnEmpleado(18) 
 


-- --------------------------------------------------------------------------------------------------------------
-- ----------------------------- MODULO SEDE INVENTARIOS ---------------------------------------------------------
-- --------------------------------------------------------------------------------------------------------------

  

-- Storaged Procedure to consult the COD_SEDE with the nombre_sede that the user choosed in the application
		DELIMITER // 
CREATE PROCEDURE ConsultCodSedeBYnombreSede (IN NombreSede nchar(50))
   BEGIN
 	SELECT
		cod_sede 	FROM		sede
	WHERE		sede.nombre_sede = NombreSede ;
	END//

 CALL ConsultCodSedeBYnombreSede ('alkosto 68');
 


-- ---------------------------------------------------------------------------------------------------------------
-- ------------------------------------- MODULO CONTROL -------------------------------------------------------------
-- ---------------------------------------------------------------------------------------------------------------

-- UPDATE the estadoControl of the table empleado_proceso 
DELIMITER //
create procedure UpdateEstadoEMPLEADO_CONTROL(in estadoControl nchar (10),in codEmpleadoProceso bigint)
begin 
update empleado_proceso set empleado_proceso.estadoControl =estadoControl where empleado_proceso.cod_empleado_proceso=codEmpleadoProceso;
end //




-- Storaged Procedure to Insert a new PROCESO _ CONTROL
DELIMITER //
create procedure insertnewProcesoControl(in codControl bigint,in fechaProcesoControl nchar (10), in DescripcProcesoControl nchar (200), in CodEmpleado bigint, in codEmpleadoProceso bigint)
begin 
insert into proceso_control values (null,codControl,fechaProcesoControl,DescripcProcesoControl,CodEmpleado,codEmpleadoProceso);
end//


-- Storaged Procedure to Consult the Pending Controles of a SEDE 
DELIMITER //
create procedure ConsultPendingControlesBysede(in codSede  bigint)
begin 
select empleado_proceso.cod_empleado as 'Codigo Del Empleado',empleado_proceso.Descripcion_procesoRealizado as 'Descripcion Del Proceso Realizado',
empleado_proceso.fecha_proceso as 'fecha',empleado_proceso.cod_empleado_proceso as 'CODIGO DEL PROCESO PARA CONTROL' from empleado_proceso
inner join empleado on empleado.cod_empleado=empleado_proceso.cod_empleado  
where empleado.cod_sede =codSede and empleado_proceso.estadoControl='En Espera';
end//

call ConsultPendingControlesBysede(1)


-- Storaged Procedure to Consult ALL the Pending Controls (only the ADMIN can consult this)
DELIMITER //
create procedure ConsultALLPendingControls()
begin 
select empleado_proceso.cod_empleado as 'Codigo Del Empleado',empleado_proceso.Descripcion_procesoRealizado as 'Descripcion Del Proceso Realizado',
empleado_proceso.fecha_proceso as 'fecha',empleado_proceso.cod_empleado_proceso as 'CODIGO DEL PROCESO PARA CONTROL' from empleado_proceso
inner join empleado on empleado.cod_empleado=empleado_proceso.cod_empleado  
where empleado_proceso.estadoControl='En Espera';
end//

call ConsultALLPendingControls()












SELECT*FROM empleado_proceso


select*from empleado_proceso
 

  
-- Storaged Procedure to Insert a new Cerdo_Viaje from the planta crianza to planta sacrificio
DELIMITER //
 create PROCEDURE InsertNewCerdo_Viaje (IN cod_cerdo INT,IN cod_viaje INT,IN fecha_viaje nchar (20))
BEGIN	INSERT INTO Cerdo_Viaje VALUES(null,cod_cerdo,cod_viaje,fecha_viaje);
END// 


-- Storaged Procedure to Insert a new control
DELIMITER //
 create PROCEDURE InsertNewControl (
IN codControl INT,
 IN Tipo nchar (50),
 IN Descripc nchar (50),
 IN CodEmpleado INT)
BEGIN	INSERT INTO control
VALUES	(
		codControl,
		Tipo,
		Descripc,
		CodEmpleado	) ;
END// 

CALL InsertNewControl (1,'Peso','Control peso de los cerdos',1);
 
 
-- procedure to select All the Tipo Control from the database to fill the JCOMBOBOX
delimiter //
create procedure FillComboBoxTipoControl()
begin
select control.tipo_control as 'tipo control'from control;
end//


call FillComboBoxTipoControl()

-- Consult JfreeChart Graph for the controles of the pigs
	DELIMITER //
 CREATE PROCEDURE ConsultCerdoTOgraphics (IN codCerdo BIGINT)
BEGIN
	SELECT		grupo_control.fecha,grupo_control.peso
	FROM		grupo_control	
	WHERE		codCerdo = grupo_control.cod_cerdo
	ORDER BY	grupo_control.fecha
	LIMIT 10 ;
	END// 
CALL ConsultCerdoTOgraphics (1) 

ALTER TABLE grupo_control AUTO_INCREMENT = 1

-- PLANTA CRIANZA
INSERT INTO control VALUES 	(1,'peso','Control Peso Cerdos' );

-- Viajes Generales
INSERT INTO control VALUES 	(2,'Viaje','Control llegada: se cuentan los productos a recivir en la planta' );

-- Controles Planta Sembrado
INSERT INTO control VALUES 	(3,'Proceso','Control Cembrado Semilla: Revisar los cultibos en busca de semillas en una mala pocision' );
INSERT INTO control VALUES 	(4,'Proceso','Control Regado Semilla: Asersiorese de que los cultibos se regaron correctamente' );
INSERT INTO control VALUES 	(5,'Proceso','Control Recoleccion Semilla: Asegurese de que los insumos recolectados esten en buenas condiciones');

-- Control planta Resepcion de Granos
insert into control values  (6,'Proceso','Verifique que el lavado se realizo correctamente');
insert into control values  (7,'Proceso','Controle que las partes se han eliminado correctamente');
insert into control values (11,'Proceso','Acersiorese de que la mezcla genero un concentrado aceptable');
insert into control values (12,'Proceso','identifique las semillas mal desparicitadas y eliminelas');

insert into control values  (8,'Proceso','Verifique que el Cerdo ha muerto correctamente');
insert into control values  (9,'Proceso','Verifique que el proceso de despelleje finalizo correctamente');
insert into control values  (10,'Calidad','Revise cada producto y verifique que se empaco adecuadamente');
  

-- Storaged Procedure to Insert a new control_grupo third table
DELIMITER // 
CREATE PROCEDURE InsertNewGrupo_Control (IN CodCerdo INT,IN CodControl INT,iN Peso INT,in fecha nchar(20))
BEGIN
	INSERT INTO grupo_control VALUES(NULL,CodCerdo,CodControl,Peso,fecha) ;
END// 
delete from grupo_control where grupo_control.cod_grupo_control=4

-- Storaged Procedure to Consult and evite the insercion of a CONTROL of one pig in the same day
DELIMITER //
 CREATE PROCEDURE ValidateFechaControl (iN FechaControl nchar (20),IN codCerdo INT)
BEGIN
	SELECT grupo_control.fecha
	FROM		grupo_control
	WHERE		grupo_control.fecha= FechaControl AND grupo_control.cod_cerdo = codCerdo ;
	END//

 CALL ValidateFechaControl ('01/08/2013', 1);

SELECT	*FROM	control;

-- procedure to select the description and code of a CONTROL by the choosed TIPO 

DELIMITER //
 create PROCEDURE ConsultcodANDdescrpcionByTipoControl (IN TipoControl varchar (20))
BEGIN
select control.cod_control as 'cod',control.Descripcion_control from control where control.tipo_control=TipoControl;
END//

call ConsultcodANDdescrpcionByTipoControl('peso')
-- Consult the Average of a group in a espesific Date

DELIMITER //
 create PROCEDURE AverageControlGrupos (IN FechaControl nchar (20),IN codGrupo INT)
BEGIN
	SELECT
		grupo_control.fecha,
		AVG(grupo_control.peso)
	FROM
		grupo_control 
	INNER JOIN cerdo ON  grupo_control.cod_cerdo=cerdo.cod_cerdo 
	INNER JOIN grupo ON   grupo.cod_grupo=cerdo.cod_grupo
	WHERE
		grupo_control.fecha = FechaControl
	AND grupo.cod_grupo =codGrupo
	GROUP BY
		grupo_control.fecha;
	END
//   


CALL AverageControlGrupos ('12/11/2013', 1);
CALL AverageControlGrupos ('12/11/2013', 2) 

-- el control de un cerdo espesifico
DELIMITER //
CREATE PROCEDURE ConsultTheControlPesoOfAPig (in CodCerdo int)
begin
SELECT cod_control as 'Codigo Control',fecha as 'Fecha Control',cod_cerdo as 'Codigo Cerdo',peso as 'Peso Cerdo' from grupo_control
WHERE	cod_cerdo = CodCerdo;
END
//

Call ConsultTheControlPesoOfAPig(1)
 
SELECT*FROM control
-- Consult All The CONTROLES DE PROCESO  realized in a SEDE 
DELIMITER //
CREATE PROCEDURE ConsultProcesoControlBYsede (in CodSede int)
begin
 END
//


call ConsultProcesoControlBYsede (1)


-- los cerdos que pertenecen a un grupo espesifico

DELIMITER //
 CREATE PROCEDURE ConsultPigsFromAGroup (IN codGrupo BIGINT)
BEGIN
SELECT 
	cerdo.cod_cerdo as 'codigo Cerdo',
	cerdo.estado_cerdo  as 'estado',
	cerdo.fecha_nacimiento as 'fecha nacimiento',
	cerdo.Genero_cerdo as 'genero',
	grupo.cod_grupo as 'codigo grupo',
	grupo.cantidad
FROM 	grupo INNER JOIN cerdo ON cerdo.cod_grupo = grupo.cod_grupo
WHERE 	grupo.cod_grupo = codGrupo;
END
//

Call ConsultPigsFromAGroup (2)
  
call ConsultTheControlPesoOfAPig (2) 

 

CALL AverageControlGrupos ('09/07/2013',3);
CALL AverageControlGrupos ('09/07/2013',4);


-- CONSULT all the pigs by ESTADO
 
DELIMITER //
 CREATE PROCEDURE ConsultPigsByEstado (in estado char(20))
BEGIN
select cerdo.cod_cerdo as 'codigo del cerdo', cerdo.cod_grupo as 'grupo', cerdo.Genero_cerdo as 'genero' from cerdo
where cerdo.estado_cerdo=estado;
END
//
call ConsultPigsByEstado('crecimiento')


-- INSERT A NEW PARTO

select*from parto

DELIMITER //
 CREATE PROCEDURE InsertNewParto (IN codcerdo BIGINT,in cantidad bigint, in fecha nchar (30))
BEGIN
insert into parto values(null,codcerdo,cantidad,fecha);
END
//

call InsertNewParto(2,3,'13/07/2013');

-- los partos que ha tenido cada cerdo 

delimiter//
create procedure PartosDeunCerdo(in CodMadre bigint)
BEGIN
select cod_cerdo as 'Codigo Madre',cantdad,fecha from parto where cod_cerdo=CodMadre;
END//

call PartosDeunCerdo (1)


-- Consult the genre of a espesific pig
delimiter//
create procedure ConsultTheGenreOfThePig1(in Codcerdo bigint)
BEGIN
SELECT cerdo.Genero_cerdo from cerdo where cod_cerdo=Codcerdo;
END//

call ConsultTheGenreOfThePig1 (1)


select * from parto
delimiter//
create procedure ConsultarPartosCerdoTOgraphics (in Codcerdo bigint)
BEGIN
SELECT parto.fecha as 'fecha', parto.cantdad as 'cantidad' from cerdo inner join parto on parto.cod_Cerdo=cerdo.cod_cerdo  where cerdo.cod_cerdo=Codcerdo;
END//

call ConsultarPartosCerdoTOgraphics(2);
 

delimiter//
create procedure ConsultForARepitedParto (in Codcerdo bigint,in date nchar(30))
BEGIN
select parto.fecha from parto where parto.Cod_cerdo=Codcerdo and parto.fecha=date;
END//

call ConsultForARepitedParto(3,'12/11/2013')


update cerdo set cerdo.estado_cerdo='Crecimiento' where cerdo.cod_cerdo=15
-- Consult the recomendated Males of a group to Reproduce

delimiter //
create procedure ConsultRecomendatesMalesOfAGroup(in CodGroup bigint)
begin
select cerdo.cod_cerdo as 'cerdo',cerdo.descripcion_cerdo as 'descripcion', cerdo.fecha_nacimiento as 'nacimiento'
from cerdo inner join grupo on grupo.cod_grupo=cerdo.cod_grupo
where cerdo.estado_cerdo='Engorde' and cerdo.Genero_cerdo='M' and grupo.cod_grupo=CodGroup;
END//

select*from cerdo

call ConsultRecomendatesMalesOfAGroup (1)






select *from grupo

-- insert a new reproduccion in the database
delimiter //
create procedure InsertNewREPRODUCCION (in codReproduccion bigint,in date nchar(30))
BEGIN
insert into reproduccion values (codReproduccion,date);
END//

-- insert a new reproduccion_Cerdo in the database
delimiter //
create procedure InsertNewREPRODUCCION_CERDO (in codReproduccion bigint,in cod_cerdo bigint,in cod_cerdoHEMBRA BIGINT)
BEGIN
insert into REPRODUCCION_CERDO values (NULL,codReproduccion,cod_cerdo,cod_cerdoHEMBRA);
END//


-- Consult the last reproduccion inserted and show the code
delimiter //
create procedure ConsultLastCodReproduccion()
BEGIN
select CodReproduccion from reproduccion order by CodReproduccion desc limit 1;
END//

select* from reproduccion_cerdo

delete from reproduccion where CodReproduccion=3


select *from cerdo

-- Update the estado of a cerdo depending on hes weight
delimiter //
create procedure UpdateEstadoCerdo(in CodCerdo bigint,in Estado nchar(20))
BEGIN
UPDATE cerdo set cerdo.estado_cerdo = Estado where cerdo.cod_cerdo=CodCerdo;
end// 

-- CREATe the first group for death pigs
insert into grupo values(0,"Grupo Cerdos Muertos",0,"disponible")

call UpdateEstadoCerdo (1,'Desarrollo')   


-- Storage procedure to Consult the LAST registered weight of the pig in the table Control
delimiter //
create procedure ConsultTheLastPESOofthePig  (in cod_cerdo bigint)
begin
select grupo_control.cod_cerdo as 'cerdo', grupo_control.peso as 'peso'
 from grupo_control where grupo_control.cod_cerdo=cod_cerdo order by grupo_control.cod_grupo_control DESC limit 1;
END//


call ConsultTheLastPESOofthePig(1)
describe empleado_proceso



-- Update the estado of the ALIMENTACION by the grupo
delimiter //
create procedure UpdateAlimentacionGrupo(in CodGroup bigint,in Estado char(10))
BEGIN
UPDATE grupo set grupo.alimentacion = Estado where grupo.cod_grupo=CodGroup;
end// 



-- -------------------------------------------------------------------------------------------
-- ------------------------------Modulo PROCESOS------------------------------------------
-- --------------------------------------------------------------------------------------------------
-- -------------------------------------------------------------------------------------------

-- procedure to Consult the employess by CARGO
delimiter //
create procedure ConsultEmployeeByCargo()
begin
select*from empleado where empleado.Cargo_empleado='Empleado Conductor' and empleado.estado='Activo';
end//

call ConsultEmployeeByCargo()

-- procedure to insert a new producto_proceso
delimiter //
create procedure InsertNewproducto_proceso(in CodProceso bigint,in CodProducto bigint,in AmountInsumos bigint)
begin
insert into producto_proceso values (null,CodProceso,CodProducto,AmountInsumos);
end//


call InsertNewproducto_proceso(1,1)


-- Consult table Empleado Proceso BY CODIGO
delimiter //
create procedure ConsultEmpleadoProcesobyCOD (in CodEmpleadoProceso bigint)
BEGIN
select * from empleado_proceso 
 where empleado_proceso.cod_empleado_proceso=CodEmpleadoProceso;
END
//

call ConsultEmpleadoProcesobyCOD(10)




-- procedure to consult ESTADO_MAQUINA to validate if its allowed to procces
delimiter //
create procedure ConsultEstadoMaquina(in codMaquina bigint)
begin
select maquina.estado as 'estado' from maquina
where maquina.cod_maquina=codMaquina;
end//

call ConsultEstadoMaquina (6)

-- procedure to select the description of a process
delimiter //
create procedure ConsultDescripcionANDcodAndcodMaquinaByNombre(in nombre_proceso nchar(30))
begin
select proceso.descripcion_proceso as 'Descripcion_Proceso' , proceso.cod_proceso as 'proceso',maquina.cod_maquina as 'cod maquina'
 from proceso  inner join maquina on maquina.cod_proceso=proceso.cod_proceso
where proceso.nombre_proceso =nombre_proceso;
end//

 
call ConsultDescripcionANDcodAndcodMaquinaByNombre('Sembrado')


  

-- procedure to select All the Processes of the database to fill the JCOMBOBOX
delimiter //
create procedure FillComboBoxProcesses()
begin
select proceso.nombre_proceso as 'Nombre Proceso'from proceso;
end//

 update cerdo set cod_grupo=100 where cod_cerdo=2
select*from cerdo


-- Storage procedure to consult the last code of the tratamiento to show in the form so the user doesnt have to choose one
	DELIMITER //
 CREATE PROCEDURE ConsultCodTratamientoTOshow ()
 BEGIN
	SELECT*	FROM tratamiento ORDER BY cod_tratamiento DESC	LIMIT 1 ;	
END
// 

CALL ConsultCodTratamientoTOshow () 



-- Storage procedure to consult the last code of the tratamiento to show in the form so the user doesnt have to choose one
	DELIMITER //
 CREATE PROCEDURE ConsultCodVacunaTOshow ()
 BEGIN
	SELECT*	FROM vacuna ORDER BY cod_vacuna DESC	LIMIT 1 ;	
END
// 

CALL ConsultCodVacunaTOshow () 



-- Storage procedure to consult the last code of the HISTORIA CLINICA to show in the form so the user doesnt have to choose one
	DELIMITER //
 CREATE PROCEDURE ConsultHistoriaClinicaTOSHOW ()
 BEGIN
	SELECT*	FROM historia_clinica ORDER BY cod_historiaClinica DESC	LIMIT 1 ;	
END
// 

CALL ConsultHistoriaClinicaTOSHOW () 

select*from historia_clinica

insert into historia_clinica values (1,6,1,1,51,'05/08/2013')


-- Storage procedure to Insert into tratamiento
	DELIMITER //
 CREATE PROCEDURE InsertNewTratamiento (in cod bigint,in nombre nchar(50),in tipo nchar (50),in descrip nchar (200))
 BEGIN
	insert into tratamiento values (cod,nombre,tipo,descrip);
END
//  
 
-- Storage procedure to Insert into Vacuna
	DELIMITER //
 CREATE PROCEDURE InsertNewVacuna (in cod bigint,in tipo nchar (50),in Costo bigint,in descrip nchar (200),in nombre nchar(50))
 BEGIN
	insert into vacuna values (cod,tipo,Costo,descrip,nombre);
END
//



-- Storage procedure to Insert into Historia_Medica
	DELIMITER //
 CREATE PROCEDURE InsertNewHistoria_Medica (in cod bigint,in cod_cerdo bigint, in cod_tratamiento bigint,in cod_vacuna bigint,in cod_grupoEnfermo bigint,in fecha nchar(20))
 BEGIN
	insert into historia_clinica values (cod,cod_cerdo,cod_tratamiento,cod_vacuna,cod_grupoEnfermo,fecha);
END
//
call InsertNewHistoria_Medica(3,9,1,2,51,'sd')
 
 


-- Storage procedure to Insert into Historia_Medica
	DELIMITER //
 CREATE PROCEDURE InsertNewMortalidad (in CodCerdo bigint,in fecha nchar(20))
 BEGIN
	insert into mortalidad values (null,CodCerdo,fecha);
END
//

call InsertNewMortalidad(7,'07/08/2013')

select*from mortalidad



-- Storage procedure to Insert into Historia_Medica
	DELIMITER //
 create PROCEDURE ConsultMortalidadGRUPOtoGraphics (in DateFrom nchar(10),in DateTO nchar (10))
 BEGIN
	Select mortalidad.fecha_muerte,mortalidad.cod_cerdo from mortalidad 
where mortalidad.fecha_muerte>=DateFrom and mortalidad.fecha_muerte <=DateTO;
END
//
select*from mortalidad
 
call ConsultMortalidadGRUPOtoGraphics('2013/07/04','2013/08/08');

insert into mortalidad values (null,3,'2013/08/05')
  



 
 
-- Storage procedure to Insert into EMPLEADO_PROCESO
	DELIMITER //
 CREATE PROCEDURE InsertNewEmpleadoProceso (in CodEmpleado bigint,in codMaquin bigint,in Date nchar(30),in descripcion nchar(200))
 BEGIN
	insert into empleado_proceso values (null,CodEmpleado,codMaquin,Date,'En Espera',descripcion);
END
//
describe empleado_proceso
call InsertNewEmpleadoProceso() 

   


-- STORAGEd procedure to insert a new producto_viaje
	DELIMITER //
 CREATE PROCEDURE InsertNewProductoViaje (in cod_producto bigint,in cod_viaje bigint,in carga bigint,in fecha nchar (20))
 BEGIN
	insert into producto_viaje values (null,cod_producto,cod_viaje,carga,fecha);
END
// 
call InsertNewProductoViaje(1,1,50,'03/11/2013') 


-- STORAGEd procedure to COnsult all the viajes for the admin
	DELIMITER //
 CREATE PROCEDURE ConsultViajes ()
 BEGIN
	select viaje.*, camion.placa_camion as 'Placa Camion',camion.cod_empleado as 'Conductor' from viaje
inner join camion on camion.cod_viaje= viaje.cod_viaje;
END
// 
call ConsultViajes() 


-- ---------------------------------------------------------------------------------------------------------
-- ----------------------------------- MODULO INVENTARIO ---------------------------------------------------
-- ---------------------------------------------------------------------------------------------------------
 

--  Consult inventario by the name of the sede 
DELIMITER //
 create PROCEDURE ConsultInventarioSedeBynombreInventario (in NombreInventario varchar (20),in cod_sede bigint)
 BEGIN
Select inventario.total ,inventario.cod_inventario from inventario 
where inventario.nombre=NombreInventario and inventario.cod_sede=cod_sede;
END
//


call ConsultInventarioSedeBynombreInventario('concentrado',2)

-- Select the Inventario of a sede

DELIMITER //
 create PROCEDURE ConsultInventarioBySEDE (in CodSede bigint)
 BEGIN
	select sede.cod_inventario as 'inventario', inventario.total from inventario where sede.cod_sede=CodSede;
END
//
call 

-- ---------------------------------------------------------------------------
-- Substract  la CANTIDAD al inventario de la sede al realizar un VIAJE--
-- -------------------------------------------------------------------------
DELIMITER //
 create procedure UpdateInventarioSubstractAmount(in Amount bigint,in CodInventario bigint)
begin
update  inventario set inventario.total = inventario.total-Amount
where inventario.cod_inventario=CodInventario;
end//

call UpdateInventarioSubstractAmount(2,1)
 
delete from empleado where empleado.cod_empleado =2
 
 
-- procedure to UPDATE the amount to the INVENTARIO 
delimiter //
create procedure UpdateAmountInventarioAftertProcess(in Amount bigint,in codInventario bigint)
begin
update  inventario set inventario.total = inventario.total+Amount
where inventario.cod_inventario=codInventario;
end//


call UpdateAmountInventarioAftertProcess(1,1)
 
 



-- ------------------------------------------------------------------------------------------------------------------------
-- -----------------------------------------  MODULO VIAJES --------------------------------------------------------
-- ----------------------------------------------------------------------------------------------------------------------------

DELIMITER //
 create PROCEDURE UpdateESTADOviaje (in EstadoViaje varchar(20),in CodViaje bigint)
 BEGIN
update viaje set viaje.estado_viaje=EstadoViaje where viaje.cod_viaje=CodViaje; 
END
//

call UpdateESTADOviaje ("Realizado",2);

 -- Consult The VIAJE.ESTADO by the EMPLEADO.COD_EMPLEADO
DELIMITER //
 create PROCEDURE ConsultEstadoViajeBYcodEmpleado (in CodEmpleado varchar(20))
 BEGIN
select viaje.estado_viaje as 'estado' , viaje.salida_viaje as 'salida' from viaje inner join camion on camion.cod_viaje= viaje.cod_viaje and camion.cod_empleado=CodEmpleado;
END
// 

call ConsultEstadoViajeBYcodEmpleado(1) 


--  Consult SEDE_Nombre By the USUARIO_NOMBREusuario
DELIMITER //
 create PROCEDURE ConsultSedeByUser (in UserName varchar(20))
 BEGIN
Select sede.cod_sede, sede.nombre_sede, empleado.Cod_empleado as 'cod empleado' from sede inner join empleado on empleado.cod_sede= sede.cod_sede inner join usuario on usuario.nombre_usuario=empleado.nombre_usuario
where usuario.nombre_usuario=UserName;
END
//

call ConsultSedeByUser('andru5')



--  Consult viaje By the cod
DELIMITER //
 create PROCEDURE ConsultViajeBYcod (in cod bigint)
 BEGIN
Select * from viaje where viaje.cod_viaje=cod;
END
//

call ConsultViajeBYcod(1)



--  Consult viaje By the cod
DELIMITER //
 create PROCEDURE InsertNewControl_viaje (in cod_viaje bigint,in cod_control bigint,in cantidad_llegada bigint,in descipcion nchar(100),in cod_empleado bigint)
 BEGIN
insert into control_viaje values (null,cod_viaje,cod_control,cantidad_llegada,descipcion,cod_empleado);
END
//

call InsertNewControl_viaje()

describe control_viaje





-- GLOBAL STORED PROCEDURE to execute  any query in any database
 
DELIMITER //
create procedure Globalconsult2 (in consult nchar(20))
BEGIN  
SET @s = CONCAT(consult);
PREPARE stmt3 FROM @s;
 EXECUTE stmt3;
END
// 


call Globalconsult2('alter table cliente modify cod_cliente BIGINT auto_increment') 



-- GLOBAL STORED PROCEDURE to execute  A Global COnsult For 1 table
 
DELIMITER //
create procedure SelectALLfrom (in TableName nchar(20))
BEGIN  
SET @s = CONCAT_WS('','select * from ',TableName);
PREPARE stmt3 FROM @s;
 EXECUTE stmt3;
END
// 

call SelectALLfrom('inventario')

select CONCAT_WS('','select * from ','usuario');


select*from usuario

-- Consult the amount of products in stock for each SEDE

 
-- consult SEDES
select sede.nombre_sede, sede.direccion_sede,telefono_sede from sede where sede.cod_sede>5


select producto.nombre_producto as 'produto',producto.precio as 'precio por libra',inventario.total as 'Cantidad En Bodega' from producto inner join inventario on inventario.cod_producto=producto.cod_producto inner join sede on inventario.cod_sede = sede.cod_sede where sede.cod_sede=" 6"

insert into inventario values (35,39,'chuleta',6,9)
select*from inventario
select*from usuario
select*from producto
   
ALTER TABLE factura AUTO_INCREMENT=1035

insert into factura values (null,'27/11/2013',1,'En Espera');
 