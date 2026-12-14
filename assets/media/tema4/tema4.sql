-- Tema 4 | Fundamentos de Informática
-- Ejecutar una vez en una base SQLite vacía. Datos docentes, no operativos.
PRAGMA foreign_keys = ON;
BEGIN;

-- Compañía aérea. Las horas están en UTC; no se modelan las fechas.
CREATE TABLE flota (
    modelo TEXT PRIMARY KEY NOT NULL,
    asientos INTEGER NOT NULL CHECK (asientos > 0),
    autonomia INTEGER NOT NULL,
    revision INTEGER NOT NULL
);
INSERT INTO flota VALUES
 ('Airbus-340',249,12700,1000), ('Airbus-321',186,4000,750),
 ('Airbus-320/200',150,3500,2500), ('Airbus-319',126,2200,2000),
 ('Boeing-747',404,13000,500), ('Boeing-757',200,3700,500),
 ('MD-88',150,2900,750), ('MD-87',109,2900,1000),
 ('ATR-72',68,1722,850), ('CRJ-200',50,3045,1250),
 ('Fokker-50',50,2252,750), ('Dash-8-Q300',52,1511,650);

CREATE TABLE vuelos (
    codigo_vuelo TEXT PRIMARY KEY NOT NULL
        CHECK (length(codigo_vuelo) = 4),
    origen TEXT NOT NULL,
    destino TEXT NOT NULL,
    salida TEXT NOT NULL,
    llegada TEXT NOT NULL,
    modelo TEXT NOT NULL REFERENCES flota(modelo)
);
INSERT INTO vuelos VALUES
 ('1257','Granada','Barcelona','11:15','12:30','MD-88'),
 ('0270','Madrid','Granada','16:30','17:35','Airbus-319'),
 ('8254','Granada','Melilla','16:10','17:00','Fokker-50'),
 ('9211','Granada','Mallorca','09:25','10:35','Airbus-319'),
 ('3100','Madrid','Lisboa','05:45','06:55','Airbus-320/200'),
 ('0575','Vigo','Madrid','12:55','14:00','Airbus-319'),
 ('1619','Vigo','Barcelona','05:30','07:00','MD-88'),
 ('0572','Madrid','Vigo','05:25','06:35','Airbus-319'),
 ('1608','Barcelona','Vigo','15:10','16:45','MD-88'),
 ('1245','Granada','Madrid','16:30','17:35','MD-88'),
 ('0277','Barcelona','Granada','09:10','10:35','Airbus-319'),
 ('0271','Granada','Madrid','07:15','08:10','MD-88');
CREATE VIEW vuelos_manana AS SELECT * FROM vuelos WHERE salida < '12:00';
CREATE VIEW vuelos_tarde AS SELECT * FROM vuelos WHERE salida >= '12:00';

CREATE TABLE aviones (
    matricula TEXT PRIMARY KEY NOT NULL,
    modelo TEXT NOT NULL REFERENCES flota(modelo),
    horas INTEGER NOT NULL
);
INSERT INTO aviones VALUES
 ('EC-CKE','CRJ-200',35532), ('EC-HZJ','Fokker-50',27324),
 ('EC-FIN','Fokker-50',43207), ('EC-CVE','Dash-8-Q300',2324);

CREATE TABLE pilotos (id INTEGER PRIMARY KEY, nombre TEXT, direccion TEXT);
INSERT INTO pilotos VALUES
 (1733,'Valentín','Prin, 37'),(1534,'Sebastián','Rua, 45'),(3035,'Pablo','Recogidas, 27');

-- Los dos catálogos de la diapositiva 51 son independientes de la tabla flota.
CREATE TABLE aviones_iberia (modelo TEXT PRIMARY KEY NOT NULL);
CREATE TABLE aviones_aireuropa (modelo TEXT PRIMARY KEY NOT NULL);
INSERT INTO aviones_iberia VALUES
 ('Airbus-340'),('Airbus-321'),('Airbus-320/200'),('Airbus-319'),
 ('Boeing-747'),('Boeing-757'),('MD-88');
INSERT INTO aviones_aireuropa VALUES
 ('Boeing-737/300'),('Boeing-737/400'),('Boeing-737/600'),
 ('Boeing-737/800'),('Boeing-767/300'),('Boeing-747');

-- Universidad. Identificadores ficticios en lugar de documentos personales.
CREATE TABLE alumno (dni TEXT PRIMARY KEY NOT NULL, nombre TEXT NOT NULL, grupo TEXT NOT NULL);
CREATE TABLE asignatura (codigo INTEGER PRIMARY KEY, siglas TEXT NOT NULL, nombre TEXT NOT NULL);
CREATE TABLE cursa (
    dni TEXT NOT NULL REFERENCES alumno(dni),
    codigo INTEGER NOT NULL REFERENCES asignatura(codigo),
    PRIMARY KEY (codigo, dni)
);
INSERT INTO alumno VALUES ('A01','Ana','G-11'),('A02','Luis','G-12'),('A03','Mar','G-13');
INSERT INTO asignatura VALUES
 (95000001,'ALGE','Álgebra'),(95000002,'CALC','Cálculo'),
 (95000003,'FIS1','Física General 1'),(95000004,'IING','Introducción a la Ingeniería de Telecomunicación'),
 (95000005,'FTEL','Fundamentos de los Sistemas Telemáticos');
INSERT INTO cursa VALUES
 ('A01',95000001),('A02',95000001),('A03',95000001),('A01',95000002),('A02',95000002);

-- Cine: un estudio por película en el modelo simplificado.
CREATE TABLE estudio (id_estudio INTEGER PRIMARY KEY, nombre TEXT NOT NULL);
CREATE TABLE pelicula (
    id_peli INTEGER PRIMARY KEY, titulo TEXT NOT NULL, anio INTEGER NOT NULL,
    id_estudio INTEGER NOT NULL REFERENCES estudio(id_estudio)
);
CREATE TABLE actor (id_actor INTEGER PRIMARY KEY, nombre TEXT NOT NULL);
CREATE TABLE actua (
    id_actor INTEGER NOT NULL REFERENCES actor(id_actor),
    id_peli INTEGER NOT NULL REFERENCES pelicula(id_peli),
    PRIMARY KEY (id_actor, id_peli)
);
INSERT INTO estudio VALUES (1,'Paramount'),(2,'Walt Disney'),(3,'Century Fox');
INSERT INTO pelicula VALUES (1,'Avatar',2009,3),(2,'Titanic',1997,1);
INSERT INTO actor VALUES (1,'Leonardo DiCaprio'),(2,'Kate Winslet'),(3,'Zoe Saldaña');
INSERT INTO actua VALUES (1,2),(2,2),(3,1);

-- Prácticas: fabricantes y productos.
CREATE TABLE fabricante (
    id INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL
);
CREATE TABLE producto (
    id INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL,
    precio INTEGER NOT NULL CHECK (precio >= 0),
    id_fabricante INTEGER NOT NULL REFERENCES fabricante(id)
);
INSERT INTO fabricante VALUES (1,'panadero'),(2,'librero'),(3,'pescadero');
INSERT INTO producto VALUES (1,'rosca',2,1),(3,'libreta',2,2),(2,'pescadilla',5,3);


-- Biblioteca: esquema de la página 65, con datos ficticios para practicar.
CREATE TABLE escritor (
    idEscritor INTEGER PRIMARY KEY, fechaNacimiento TEXT, nacionalidad TEXT, nombre TEXT NOT NULL
);
CREATE TABLE libro (
    idLibro INTEGER PRIMARY KEY, argumento TEXT, editorial TEXT, fechaEdicion TEXT,
    paginas INTEGER, tipo TEXT, titulo TEXT NOT NULL
);
CREATE TABLE lector (
    idLector INTEGER PRIMARY KEY, fechaNacimiento TEXT, nombre TEXT NOT NULL
);
CREATE TABLE escribe (
    id_escritor INTEGER NOT NULL REFERENCES escritor(idEscritor),
    id_libro INTEGER NOT NULL REFERENCES libro(idLibro),
    fechaEscritura TEXT,
    PRIMARY KEY (id_escritor,id_libro)
);
CREATE TABLE lee (
    id_lector INTEGER NOT NULL REFERENCES lector(idLector),
    id_libro INTEGER NOT NULL REFERENCES libro(idLibro),
    fechaLectura TEXT, opinion TEXT,
    PRIMARY KEY (id_lector,id_libro)
);
INSERT INTO escritor (idEscritor,nombre) VALUES (1,'Clara'),(2,'Pablo');
INSERT INTO libro (idLibro,titulo,paginas) VALUES (1,'El faro',128),(2,'La isla',240),(3,'El puente',92);
INSERT INTO lector (idLector,nombre) VALUES (1,'Inés'),(2,'Omar');
INSERT INTO escribe VALUES (1,1,'2020-05-30'),(1,2,'2021-10-12'),(2,2,'2021-10-12'),(2,3,'2022-05-06');
INSERT INTO lee VALUES (1,1,'2025-03-01','Me gustó el final'),(1,2,'2025-04-20','Muy entretenido'),(2,1,'2025-04-22','Lo recomendaría');
COMMIT;
