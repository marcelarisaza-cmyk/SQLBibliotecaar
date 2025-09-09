CREATE DATABASE Bibliotecar

USE Bibliotecar

	--Vamos a crear las Tablas Principales 1-3

	CREATE TABLE Tema ( --(tabla principal) Almacenamiento a tratar el libro.
		Id int IDENTITY NOT NULL,  --es una columna autoincremental y que debe tener siempre un valor registrado
		CONSTRAINT pk_Tema_Id PRIMARY KEY(Id), --Id unico del tema (clave primaria)
		NombreTema varchar(50) NOT NULL --Descipcion como nombre 
	)
	--vamos a crear los índices de la tabla tema

	CREATE UNIQUE INDEX ix_Tema_NombreTema
	ON Tema(NombreTema)

	--Vamos a crear las Tablas Principales 2-3

	CREATE TABLE Categoria ( -- (tabla principal) para la clasificacion de libros 
		Id int IDENTITY NOT NULL,  --es una columna autoincremental y que debe tener siempre un valor registrado
		CONSTRAINT pk_categoria_Id PRIMARY KEY(Id), --Id unico del tema (clave primaria)
		BEIL varchar(50) NOT NULL --Descipcion y en ingles ISBN ​ es un identificador único para libros
	)

	--vamos a crear los índices de la tabla Categoria

	CREATE UNIQUE INDEX ix_Categoria_BEIL
	ON Categoria(BEIL)
	
	--Vamos a crear las Tablas Principales 3-3

	CREATE TABLE Pais ( -- (tabla principal) almacena los paises 
		Id int IDENTITY NOT NULL,  --es una columna autoincremental y que debe tener siempre un valor registrado
		CONSTRAINT pk_Pais_Id PRIMARY KEY(Id), --Id unico del tema (clave primaria)
		NombrePais varchar(50) NOT NULL --Nombre del Pais 
	)

	--vamos a crear los índices de la tabla Pais

	CREATE UNIQUE INDEX ix_Pais_NombrePais
	ON Pais(NombrePais)

	--Vamos a crear la Tabla Tipo

	CREATE TABLE Tipo ( -- Tabla que almacena todo tipo de publicaciones de la Biblioteca 
		Id INT IDENTITY NOT NULL,
		CONSTRAINT pk_Tipo_Id PRIMARY KEY (Id), --Id unico de Tipo
		Libro VARCHAR(50) NOT NULL, --Id de Libro
		Revista VARCHAR(50) NOT NULL, --Id de Revista
		Periodico VARCHAR(50) NOT NULL, --Id de Periodico
		Tesis VARCHAR(50) NOT NULL, --Id de Tesis
		Etc VARCHAR(50) NOT NULL, --Id de cualquier otro tipo de Escrito o Impresion 
		IdTema INT NULL, -- Clave foranea de Tema relacionado 
		IdCategoria INT NULL, -- Clave foranea de la categoria relacionada 
		CONSTRAINT fk_Tipo_IdTema FOREIGN KEY (IdTema) REFERENCES Tema(Id), --se define la restriccion con ADD CONSTRAINT de las Claves Foraneas
		CONSTRAINT fk_Titulo_IdCategoria FOREIGN KEY (IdCategoria) REFERENCES Categoria(Id) --se define la restriccion con ADD CONSTRAINT de las Claves Foraneas
	)

	--Vamos a crear los Indices de Tipo
	CREATE UNIQUE INDEX ix_Tipo_Libro
	ON Tipo(Libro, revista, periodico, tesis, Etc)

	--Vamos a crear la Tabla Cuidad

	CREATE TABLE Ciudad ( -- Tabla Ciudad Almacena las ciudades correpsondiente a los escritos 
		Id int IDENTITY NOT NULL, --Id unico de Ciudad 
		CONSTRAINT pk_Ciudad_Id PRIMARY KEY(Id), 
		NombreCiudad VARCHAR(50), --Nombre de la Ciudad 
		IdPais INT, -- Clave foranea de Pais al que pertenece la ciudad
		CONSTRAINT fk_Ciudad_IdPais FOREIGN KEY(IdPais) REFERENCES Pais(Id) --se define la restriccion con ADD CONSTRAINT de las Claves Foraneas
	)

	--Crear los índices de la tabla Ciudad
	CREATE UNIQUE INDEX ix_Ciudad_NombreCiudad
	ON Ciudad(IdPais, NombreCiudad)

	--Vamos a crear la Tabla Editorial

	CREATE TABLE Editorial ( -- Tabla que almacena las diversas Editoriales 
		Id int IDENTITY NOT NULL, --Id unico de Editorial
		CONSTRAINT pk_Editorial_Id PRIMARY KEY (Id), --se define la restriccion con ADD CONSTRAINT de las Claves Foraneas
		NombreEditorial VARCHAR(50), --Nombre de la Editorial
		IdPais INT, --Clave foranea de la Ciudad donde está ubicada la editorial
		IdCiudad INT NOT NULL,
		CONSTRAINT fk_Editorial_IdCiudad FOREIGN KEY(IdCiudad) REFERENCES Ciudad(Id)
	)

	--Vamos a crear los Indices de Editorial 

	CREATE UNIQUE INDEX ix_Editorial_NombreEditorial
	ON Editorial(IdCiudad, NombreEditorial)

	--Vamos a crear la Tabla Libro

	CREATE TABLE Libro ( -- Tabla Libro
		Id INT IDENTITY NOT NULL, --Id unico de libro
		CONSTRAINT pk_Libro_Id PRIMARY KEY (Id), 
		NombreoTitulo VARCHAR(100) NOT NULL, -- Nombre o titulo del libro
		Fecha DATE  NULL, -- Fecha de publicacion o impresion
		Impresion VARCHAR(50) NOT NULL,  -- Informacion de impresion
		IdCategoria INT, -- Clave foranea Categoría del libro
		IdEditorial INT, -- Clave foranea Editorial que publico el libro
		CONSTRAINT fk_Libro_Categoria FOREIGN KEY (IdCategoria) REFERENCES Categoria(Id), --se define la restriccion con ADD CONSTRAINT de las Claves Foraneas
		CONSTRAINT fk_Libro_IdEditorial FOREIGN KEY (IdEditorial) REFERENCES Editorial(Id), --se define la restriccion con ADD CONSTRAINT de las Claves Foraneas
	)

	--Vamos a crear los Indices de Libro

	CREATE UNIQUE INDEX ix_Libro_NombreoTitulo
		ON Libro(NombreoTitulo)
 
	CREATE UNIQUE INDEX ix_Libro_Fecha
		ON Libro(Fecha)

	--Vamos a crear la Tabla Autor

	CREATE TABLE Autor ( -- Tabla Almacena los Autores de los Escritos 
		Id INT IDENTITY NOT NULL,
		CONSTRAINT pk_Autor_Id PRIMARY KEY (Id),--Id unico de Autor
		Nombre VARCHAR(50) NOT NULL, --Id del nombre del autor del libro 
		IdPais INT, --Clave foranea del pais de donde es el Autor 
		CONSTRAINT fk_Autor_IdPais FOREIGN KEY (IdPais) REFERENCES Pais(Id) --se define la restriccion con ADD CONSTRAINT de las Claves Foraneas
	)

	--Vamos a crear los Indices de Autor

CREATE UNIQUE INDEX ix_Autor_Nombre
	ON Autor(Nombre)

	--se crean las Relaciones de las tablas empezando por el orden de las Primarias a tablas intermedias 

	--Creamos la tabla LIBROAUTOR

	CREATE TABLE LibroAutor ( -- Tabla LIBRO_AUTOR para relacionar libros con autores (tabla intermedia) que relacion muchos a muchos entre Libro y Autor
		IdLibro INT NOT NULL,  -- Clave foranea de Id_libro
		CONSTRAINT fk_LibroAutor_IdLibro
			FOREIGN KEY (IdLibro) REFERENCES Libro(Id),  -- Llave primaria compuesta para evitar duplicados
		IdAutor INT NOT NULL, -- Clave foranea de Id_Autor
		CONSTRAINT fk_LibroAutor_IdAutor
			FOREIGN KEY (IdAutor) REFERENCES Autor(Id),
		CONSTRAINT pk_LibroAutor  --se define la restriccion con ADD CONSTRAINT de las Claves Foraneas
			PRIMARY KEY(IdLibro, IdAutor) --se define la restriccion con ADD CONSTRAINT de las Claves Foraneas
	)

	 --Creamos la tabla TEMALIBRO
	CREATE TABLE Temalibro ( -- Tabla TEMA_LIBRO que relación muchos a muchos entre Tema y Libro (tabla intermedia)
		IdTema INT NOT NULL, --Clave foránea de Tema 
		CONSTRAINT fk_TemaLibro_IdTema
			FOREIGN KEY (IdTema) REFERENCES Tema(Id),  -- Llave primaria compuesta para evitar duplicados
		IdLibro INT NOT NULL,  -- Clave foranea de Id_libro
		CONSTRAINT fk_TemaLibro_IdLibro
			FOREIGN KEY (IdLibro) REFERENCES Libro(Id),  -- Llave primaria compuesta para evitar duplicados 
	CONSTRAINT pk_TemaLibro  --se define la restriccion con ADD CONSTRAINT de las Claves Foraneas
			PRIMARY KEY(IdTema,IdLibro) --se define la restriccion con ADD CONSTRAINT de las Claves Foraneas

	)

	
