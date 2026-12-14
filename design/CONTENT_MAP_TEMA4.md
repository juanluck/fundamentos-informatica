# Tema 4 — Bases de datos

Fuente: [diapositivas con notas](../assets/media/tema4/tema4-resumen-ejercicios-con-notas.pdf),
66 páginas. Se mantiene la división en tres lecciones del índice.
Los ejercicios adaptan las situaciones del material de clase y añaden
variaciones para practicar. Cada lección cuenta con seis tarjetas nuevas.

| Páginas | Fuente en `teoria/tema4/` | Desarrollo | Ejercicios del libro |
|---|---|---|---|
| 1–5 | Portada e índice | Pregunta guía: cómo averiguar la capacidad de un vuelo | |
| 6–12 | `01-modelos.qmd` | Vehículos, acceso a datos, gestor, niveles, modelos y distribución | 1–5 |
| 13–38 | `02-relacionales.qmd` | Asignaturas, vuelos, claves, universidad, cardinalidades y cine | 6–11 |
| 39–54 | `03-sql.qmd` | Definición, cambios, consultas, enlaces y conjuntos | 12–16 |
| 55–65 | `03-sql.qmd` y `recursos.qmd` | Fabricantes y productos; esquema y consultas de biblioteca | 17–18 |
| 66 | Cierre | Repaso en `ejercicios.qmd` y `tarjetas.qmd` | |

## Datos y decisiones editoriales

- Las horas de los doce vuelos se expresan en UTC con formato `HH:MM`.
  Los códigos se guardan como texto para conservar el cero de `0271`.
  Se distingue el catálogo de doce modelos de los cuatro utilizados en los vuelos.
  La mañana termina a las 12:00, hora incluida en la tarde.
- En la universidad se usan identificadores ficticios. La tabla CURSA
  contiene cinco matrículas y no admite repetir la pareja alumno–asignatura.
- Página 38: las referencias de ACTUA a las películas 4 y 5, ausentes
  de la tabla mostrada, se analizan en el ejercicio 10. En la base de
  prácticas todas las referencias tienen destino y cada película tiene
  un solo estudio, como en el modelo simplificado de clase.
- La biblioteca conserva las cinco tablas de la página 65. Se añaden
  datos de ejemplo para que se puedan ejecutar las consultas del libro.

## Recursos y comprobación

En [assets/media/tema4/](../assets/media/tema4/), `tema4.sql` reconstruye
`tema4.sqlite` sobre una base vacía. Para probar los ejemplos, activar
`PRAGMA foreign_keys = ON;` en la conexión y ejecutar los bloques de
`consultas.sql`. Los cambios de prueba se deshacen con `ROLLBACK`.
`PRAGMA foreign_key_check;` debe devolver cero filas.

Los esquemas SVG de [assets/figures/tema4/](../assets/figures/tema4/)
adaptan las páginas 7 y 11 (acceso), 17–18 y 50 (vuelos), 21–24
(universidad) y 65 (biblioteca). El diagrama de la universidad muestra
las cardinalidades máximas. Los atributos se explican en el texto.

Las lecciones se escriben en Markdown de Quarto. El componente
[de fabricantes y productos](../components/tema4/_parejas.qmd)
permite comprobar el producto cartesiano, el enlace y el filtro de precio:
con el umbral inicial de 3 quedan sucesivamente 9, 3 y 1 parejas.
El recorrido principal enlaza los ejercicios del Tema 3 con las lecciones
4.1–4.3, los ejercicios del Tema 4 y la portada de prácticas.
