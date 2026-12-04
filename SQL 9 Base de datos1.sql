CREATE DATABASE IF NOT EXISTS plataforma_cursos_3fn;
USE plataforma_cursos_3fn;

CREATE TABLE Instructores (
    id_Instructor VARCHAR(30) PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL,
    biografia VARCHAR(120),
    especialidad VARCHAR(100),
    contacto VARCHAR(120)
);

CREATE TABLE Cursos (
    id_CodigoCurso VARCHAR(30) PRIMARY KEY,
    id_Instructor VARCHAR(30) NOT NULL,
    titulo VARCHAR(120) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    descripcion VARCHAR(180),
    nivelDificultad VARCHAR(50),
    CONSTRAINT fk_curso_instructor
        FOREIGN KEY (id_Instructor) REFERENCES Instructores(id_Instructor)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Modulos (
    id_Modulo VARCHAR(30) PRIMARY KEY,
    id_codigo_curso VARCHAR(30) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(180),
    orden_Secuencial INT NOT NULL,
    CONSTRAINT fk_modulo_curso
        FOREIGN KEY (id_codigo_curso) REFERENCES Cursos(id_CodigoCurso)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Lecciones (
    id_Leccion VARCHAR(30) PRIMARY KEY,
    id_Modulo VARCHAR(30) NOT NULL,
    titulo VARCHAR(120) NOT NULL,
    tipo VARCHAR(50),
    duracion_estimada VARCHAR(40),
    enlace_contenido VARCHAR(180),
    CONSTRAINT fk_leccion_modulo
        FOREIGN KEY (id_Modulo) REFERENCES Modulos(id_Modulo)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Estudiantes (
    id_Estudiante VARCHAR(30) PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL,
    apellido VARCHAR(80) NOT NULL,
    Email VARCHAR(120) NOT NULL UNIQUE,
    Fecha_registro DATE NOT NULL
);

CREATE TABLE Inscripciones (
    id_Estudiante VARCHAR(30) NOT NULL,
    id_codigo_curso VARCHAR(30) NOT NULL,
    fecha_alta DATE NOT NULL,
    Porcentaje_avance INT NOT NULL,
    Estado_finalizacion VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_Estudiante, id_codigo_curso),
    CONSTRAINT fk_inscripcion_estudiante
        FOREIGN KEY (id_Estudiante) REFERENCES Estudiantes(id_Estudiante)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_inscripcion_curso
        FOREIGN KEY (id_codigo_curso) REFERENCES Cursos(id_CodigoCurso)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Evaluaciones (
    id_Evaluacion VARCHAR(30) PRIMARY KEY,
    id_codigo_curso VARCHAR(30) NOT NULL,
    titulo VARCHAR(120) NOT NULL,
    tipo VARCHAR(50),
    Fecha_creacion DATE NOT NULL,
    CONSTRAINT fk_evaluacion_curso
        FOREIGN KEY (id_codigo_curso) REFERENCES Cursos(id_CodigoCurso)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Preguntas (
    id_Pregunta VARCHAR(30) PRIMARY KEY,
    id_Evaluacion VARCHAR(30) NOT NULL,
    Enunciado VARCHAR(200) NOT NULL,
    OpcionA VARCHAR(120),
    OpcionB VARCHAR(120),
    OpcionC VARCHAR(120),
    Opcion_correcta VARCHAR(20) NOT NULL,
    CONSTRAINT fk_pregunta_evaluacion
        FOREIGN KEY (id_Evaluacion) REFERENCES Evaluaciones(id_Evaluacion)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE Intentos (
    id_Intento VARCHAR(30) PRIMARY KEY,
    id_Estudiante VARCHAR(30) NOT NULL,
    id_Evaluacion VARCHAR(30) NOT NULL,
    FechaIntento DATE NOT NULL,
    Calificacion DECIMAL(5, 2) NOT NULL,
    Estado VARCHAR(40) NOT NULL,
    CONSTRAINT fk_intento_estudiante
        FOREIGN KEY (id_Estudiante) REFERENCES Estudiantes(id_Estudiante)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_intento_evaluacion
        FOREIGN KEY (id_Evaluacion) REFERENCES Evaluaciones(id_Evaluacion)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

INSERT INTO Instructores (id_Instructor, nombre, biografia, especialidad, contacto) VALUES
    ('INS-01', 'Carlos Gomez', 'Ing. en Software', 'Bases de datos', 'carlos@edu.com'),
    ('INS-02', 'Laura Mendez', 'Arq. Cloud', 'DevOps', 'laura@edu.com');

INSERT INTO Cursos (id_CodigoCurso, id_Instructor, titulo, precio, descripcion, nivelDificultad) VALUES
    ('CUR-10', 'INS-01', 'SQL desde Cero', 45000.00, 'Bases de datos relacionales', 'Inicial'),
    ('CUR-20', 'INS-02', 'Docker y Redes', 60000.00, 'Contenedores en produccion', 'Intermedio');

INSERT INTO Modulos (id_Modulo, id_codigo_curso, nombre, descripcion, orden_Secuencial) VALUES
    ('MOD-1', 'CUR-10', 'Introduccion', 'Conceptos base', 1),
    ('MOD-3', 'CUR-20', 'Imagenes', 'Construccion de imagenes', 1);

INSERT INTO Lecciones (id_Leccion, id_Modulo, titulo, tipo, duracion_estimada, enlace_contenido) VALUES
    ('LEC-01', 'MOD-1', 'Que es una BD', 'Video', '15m', 'https://edu.local/lec-01'),
    ('LEC-10', 'MOD-3', 'Dockerfile', 'Video', '20m', 'https://edu.local/lec-10');

INSERT INTO Estudiantes (id_Estudiante, nombre, apellido, Email, Fecha_registro) VALUES
    ('EST-500', 'Ana', 'Ruiz', 'ana@mail.com', '2026-10-15'),
    ('EST-502', 'Sofia', 'Diaz', 'sofia@mail.com', '2026-11-01');

INSERT INTO Inscripciones (id_Estudiante, id_codigo_curso, fecha_alta, Porcentaje_avance, Estado_finalizacion) VALUES
    ('EST-500', 'CUR-10', '2026-11-01', 100, 'Aprobado'),
    ('EST-502', 'CUR-20', '2026-11-10', 25, 'En curso');

INSERT INTO Evaluaciones (id_Evaluacion, id_codigo_curso, titulo, tipo, Fecha_creacion) VALUES
    ('EV-01', 'CUR-10', 'Parcial SQL', 'Multiple Choice', '2026-10-20'),
    ('EV-02', 'CUR-20', 'Quiz Contenedores', 'Practico', '2026-11-01');

INSERT INTO Preguntas (id_Pregunta, id_Evaluacion, Enunciado, OpcionA, OpcionB, OpcionC, Opcion_correcta) VALUES
    ('PR-10', 'EV-01', 'Que es FK?', 'Clave', 'Tabla', 'Fila', 'A'),
    ('PR-20', 'EV-02', 'Listar contenedores', 'docker ps', 'docker run', 'docker rm', 'A');

INSERT INTO Intentos (id_Intento, id_Estudiante, id_Evaluacion, FechaIntento, Calificacion, Estado) VALUES
    ('INT-01', 'EST-500', 'EV-01', '2026-11-02', 9.00, 'Aprobado'),
    ('INT-03', 'EST-502', 'EV-02', '2026-11-12', 8.00, 'Aprobado');

SELECT * FROM Cursos;

SELECT
    id_Estudiante AS estudiante,
    id_codigo_curso AS curso,
    Porcentaje_avance AS avance,
    Estado_finalizacion AS estado
FROM Inscripciones;

SELECT DISTINCT nivelDificultad
FROM Cursos;

SELECT id_CodigoCurso, titulo, precio, nivelDificultad
FROM Cursos
WHERE precio >= 45000.00 AND nivelDificultad = 'Inicial';

SELECT id_Estudiante, nombre, apellido, Email
FROM Estudiantes
WHERE Email LIKE '%@mail.com';

SELECT id_Intento, id_Estudiante, id_Evaluacion, Calificacion, Estado
FROM Intentos
WHERE Estado IS NOT NULL;

SELECT id_CodigoCurso, titulo, precio
FROM Cursos
ORDER BY precio DESC, titulo ASC;

SELECT id_Intento, FechaIntento, Calificacion
FROM Intentos
ORDER BY Calificacion DESC, FechaIntento ASC;

UPDATE Inscripciones
SET Porcentaje_avance = 100, Estado_finalizacion = 'Aprobado'
WHERE id_Estudiante = 'EST-502' AND id_codigo_curso = 'CUR-20';

UPDATE Intentos
SET Calificacion = 9.50
WHERE id_Intento = 'INT-01';

DELETE FROM Intentos
WHERE id_Intento = 'INT-03';