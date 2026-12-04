# Gestion de Plataforma de Cursos y Evaluaciones en SQL (3FN)

Este repositorio contiene el script **SQL (DDL y DML)** elaborado a partir del proceso de normalizacion (0FN, 1FN, 2FN y 3FN) aplicado a una plataforma educativa online que administra instructores, cursos, modulos, lecciones, estudiantes, inscripciones, evaluaciones, preguntas e intentos de examen.

## En Que Consiste el Trabajo

El trabajo consiste en transformar el modelo de datos desnormalizado en un esquema relacional en **Tercera Forma Normal (3FN)** e implementarlo en SQL para definir la estructura y manipular los registros del sistema:

- **Definicion de estructura (DDL):** Creacion de la base de datos `plataforma_cursos_3fn` y de sus 9 tablas (`Instructores`, `Cursos`, `Modulos`, `Lecciones`, `Estudiantes`, `Inscripciones`, `Evaluaciones`, `Preguntas` e `Intentos`), estableciendo claves primarias simples y compuestas, claves foraneas (`FK`), restricciones `UNIQUE` y `NOT NULL`, y reglas `ON UPDATE` y `ON DELETE` para resguardar la integridad referencial.
- **Carga de registros (INSERT):** Insercion de datos iniciales respetando el orden de dependencia entre tablas y las relaciones entre docentes, cursos, modulos, lecciones, alumnos, inscripciones, cuestionarios, preguntas y calificaciones obtenidas.
- **Consultas, filtros y ordenamientos (`SELECT`, `WHERE`, `DISTINCT`, `ORDER BY`):** Recuperacion de registros con seleccion de columnas, alias (`AS`), valores unicos (`DISTINCT`), condiciones lógicas (`AND`), busqueda por patrones (`LIKE`), comprobacion de nulos (`IS NOT NULL`) y ordenamiento ascendente (`ASC`) y descendente (`DESC`).
- **Actualizacion y eliminacion de datos (`UPDATE`, `DELETE`):** Modificacion controlada del porcentaje de avance, estado de cursada y calificaciones de intentos, y eliminacion puntual de registros en `Intentos` manteniendo la coherencia del modelo.


<img width="245" height="76" alt="9" src="https://github.com/user-attachments/assets/9890fdbb-8a24-4720-9953-b73b8bd1366f" />
