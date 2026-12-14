# Tema 3 — Estructura funcional de los ordenadores

Fuente: PDF aportado el 14 de diciembre de 2026, 201 páginas. Se usa la
numeración de las lecciones del índice de la página 3. Se conserva el
documento original en [Recursos](../assets/media/tema3/tema3-resumen-ejercicios-con-notas.pdf).

| Páginas | Fuente en `teoria/tema3/` | Desarrollo | Ejercicios del libro |
|---|---|---|---|
| 1–4 | Portada e índice | Pregunta guía y orden | |
| 5–46 | `01-procesador.qmd` | Niveles, módulos, buses y organización de CODE2 | 1–4 |
| 47–52 | `02-control.qmd` | Señales, reloj, secuenciador y estado | 5–7 |
| 53–109 | `03-lenguaje-maquina.qmd` | Formatos, repertorio, CAFE/C0DE y pila | 8–13 |
| 110–135 | `04-programacion.qmd` | Ejercicio 6 de clase: algoritmo, registros, código, traza | 14–16 |
| 136–175 | `05-ejecucion.qmd` | Captación, ejecución, accesos, ciclos, tiempo de tabla.asm | 17–21 |
| 176–200 | `06-memoria.qmd` | Localidad, tasas condicionadas y tiempo de acceso | 22–24 |
| 201 | Despedida | El repaso se organiza en tarjetas y ejercicios. | |

Las revelaciones sucesivas se convierten en texto continuo, tablas de
estados o soluciones desplegables. Los cuatro test de las páginas 160–167
conservan sus alternativas. La traza de las páginas 168–175 se resuelve
en el ejercicio 21. El resto combina problemas de clase con variaciones
para practicar. Las 36 tarjetas se han redactado para el libro.

## Comprobaciones y decisiones editoriales

- Páginas 42–46: el ejercicio de AR de 16 bits y DR de 8 bits supone
  direccionamiento por byte. No aplica ese tamaño de DR a CODE2.
- Página 85: `SUBS` resta; `0026 − 1001 = F025`, −4059 en CA2 de 16 bits.
- Páginas 100–106: `BS` salta a `0006` y envía `C0DE`. Se advierte que
  esa rama evita el HALT del fragmento y que el signo de una resta con
  desbordamiento no basta para decidir una comparación con signo.
- Páginas 108–109: `rE` actúa como SP. Se guarda el PC ya incrementado.
- Páginas 114–135 y 144: [tabla.asm](../assets/media/tema3/tabla.asm)
  transcribe la versión con etiquetas y las diez palabras de la página
  126. Se añade el código máquina, se mantiene la distinción entre
  etiquetas y direcciones absolutas y se resuelve el tiempo pendiente:
  94 instrucciones ejecutadas, 644 ciclos, 184 µs a 3,5 MHz.
- Páginas 144 y 168–175: la tabla de IN muestra siete transferencias
  visibles, no ocho filas de reloj. No se asigna un ciclo ficticio.
- Páginas 185–200: se mantienen las tasas y los tiempos de consulta.
  Las conversiones en ns de las páginas 199–200 se corrigen a 60 080 ns
  desde RAM y 12 020 ns desde caché. Los valores en µs eran correctos.

## Figuras y composición

Los SVG editables de `assets/figures/tema3/` reinterpretan los esquemas
de las páginas 37–40 (procesador), 49–51 (control), 62 (instrucción),
119–125 y 134 (bucle) y 178–180 (jerarquía). Los registros de la figura
son un esquema funcional, no un plano de todas las conexiones físicas.

Las lecciones usan Markdown y MathML con el sistema editorial del Tema 2.
Los dos temas comparten estilos, desplazamiento de tablas y el componente
de tarjetas, con seis preguntas por bloque del selector. El recorrido
principal pasa de ejercicios del Tema 2 a 3.1–3.6, ejercicios del Tema 3
y prácticas; recursos y tarjetas se abren también desde la portada y el menú.
