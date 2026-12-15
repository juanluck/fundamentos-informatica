# Tema 5 — Fundamentos de sistemas operativos

Fuente: [PDF original](../assets/media/tema5/tema5-resumen-ejercicios.pdf) de
121 páginas. Las cuatro lecciones agrupan los bloques del resumen de clase.
Las anotaciones editoriales del PDF no forman parte del texto del libro.
Se conserva la numeración de los dos ejercicios de examen y se separan de
los doce problemas breves nuevos. Hay seis tarjetas por lección.

| Páginas | Fuente en `teoria/tema5/` | Desarrollo | Práctica breve |
|---|---|---|---|
| 1–8 | `01-procesos.qmd` | Niveles, servicios, programa, proceso, PCB, concurrencia | 1–3 |
| 9–19 y 22 | `02-estados.qmd` | Admisión, estados, planificación, apropiación e intercambio | 4–6 |
| 20–21 y 24 | `03-algoritmos.qmd` | Turnos de CPU, E/S y criterios de selección | 7–9 |
| 23 y 25–26 | `04-prestaciones.qmd` | Tiempo en máquina, P47, coeficiente y rendimiento | 10–12 |
| 27–74 | `ejercicios.qmd#examen1` | Febrero de 2009: SPN, RR y corte en 70 ms | |
| 75–120 | `ejercicios.qmd#examen4` | Febrero de 2012: FCFS, prioridades y SPN | |
| 121 | Cierre | Repaso y plantillas en tarjetas y recursos | |

## Decisiones y comprobaciones

- La consulta del vuelo 1257 retoma el Tema 4. Los SVG de
  [figuras](../assets/figures/tema5/) representan las instancias del programa,
  el solapamiento de CPU y lectura, los estados de un proceso y los turnos
  de la página 24. Las duraciones de 2, 6 y 2 ms de P1 son un ejemplo nuevo.
- El fin de E/S no garantiza la CPU. El intercambio de la página 22
  libera memoria principal. Se estudia el modelo clásico de proceso completo.
- En P47 se cuenta la cola de entrada. En segundos: 11 174,16 de espera
  + 0,08 de CPU + 300,90 de E/S = 11 475,14. R = 143 439,25.
- El [cronograma](../assets/cronogramas-tema5.js) considera los dos lotes
  sin E/S ni intervalos ociosos. Cobra un despacho antes de cada turno,
  incluido el primero y, en RR, el último de D. La marca de fin se coloca
  al consumir la última unidad de CPU. La versión escrita se puede leer
  sin JavaScript. Los dos CSV usan punto y coma y el extremo derecho de
  cada intervalo.
- Los coeficientes de examen dividen el tiempo hasta el fin por la CPU
  útil del proceso. HRRN, en cambio, compara candidatos antes del despacho.

| Caso | Fin A, B, C, D o PA, PB, PC, PD (ms) | R de B o PB | Finalizados a 70 ms (ej. 1) |
|---|---|---:|---:|
| 1a · SPN | 90, 50, 20, 140 | 2,5 | 2 |
| 1b · RR | 160, 120, 60, 200 | 6 | 1 |
| 4a · FCFS | 30, 55, 75, 110 | 2,25 | |
| 4b · Prioridades | 30, 110, 50, 85 | 5 | |
| 4c · SPN | 30, 75, 50, 110 | 3,25 | |
