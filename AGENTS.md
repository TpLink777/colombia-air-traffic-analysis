# Instrucciones para agentes

Estas instrucciones cubren todo el repositorio de tráfico aéreo comercial en Colombia. Trabaja en español y explica las decisiones de forma que el estudiante pueda reproducirlas y defenderlas en la sustentación de EstudIA.

## Al iniciar una tarea

1. Lee [MEMORY.md](MEMORY.md) y la sección correspondiente del [README](README.md). Si recibes una tarea CAT, identifica su objetivo, sus criterios de aceptación y el entregable. Conserva el identificador en el resumen.
2. Comprueba el estado con `git status --short` y revisa los archivos implicados, incluidos los que todavía no están en Git. Conserva los cambios del usuario.
3. Consulta la [guía académica](docs/Proyecto_Final_Nivel_Basico_EstudIA.docx) para los requisitos de evaluación, el README para las definiciones de negocio y el [DDL](sql/Transporte_Aereo.sql) para las restricciones físicas. Si hay discrepancias, verifica el artefacto y explica el impacto antes de dar el requisito por cumplido.

## Cómo trabajar por componente

- **Documentación.** En `docs/`, vincula cada pregunta Q01–Q05 con sus indicadores, fórmulas, unidades, filtros y límites. Si cambia el modelo, sincroniza el diagrama del README con las tablas, claves y cardinalidades del DDL.
- **Pandas.** Continúa en [el notebook de exploración](notebooks/Exploracion_Transporte_Aereo.ipynb). Conserva los modos de lectura local y Colab. Usa rutas relativas y celdas ejecutables en orden desde un kernel limpio. Mantén intacto el CSV fuente y escribe los derivados en `data/processed/`. Documenta cada transformación y cuántas filas afecta.
- **PostgreSQL.** Usa nombres en `snake_case`. Carga las dimensiones antes de resolver las cinco claves de la tabla de hechos. Respeta las identidades generadas. Comprueba que cada clave natural tenga una sola coincidencia. Une los aeropuertos dos veces con alias separados para origen y destino. Evita usar `DISTINCT` para ocultar multiplicaciones de filas.
- **Consultas.** Guarda los scripts en `sql/`. Indica la pregunta, el KPI, la granularidad del resultado y los filtros. Usa aritmética decimal para porcentajes. Documenta el criterio de desempate de los rankings.
- **Power BI y sustentación.** Guarda el tablero en `dashboard/` y la presentación en `presentation/`. Identifica las unidades y la cobertura temporal. Verifica que los filtros de origen y destino actúen sobre la relación correcta. Sustenta cada hallazgo con una consulta y el período analizado.

## Verificación y cierre

Aplica los controles que correspondan a la tarea.

- En limpieza, compara filas, nulos y totales antes y después. Explica diferencias por descarte, agrupación o redondeo. Investiga las claves repetidas antes de eliminar registros.
- En carga, comprueba unicidad de dimensiones, ausencia de claves huérfanas y conciliación de pasajeros y kg con los derivados. Verifica que repetir la carga no duplique hechos.
- En SQL y BI, compara totales antes y después de los JOIN y contrasta una selección concreta de meses y rutas entre Pandas, SQL y el tablero. Prueba también períodos sin base comparable.
- En documentación, comprueba rutas, enlaces y concordancia con los archivos existentes. Distingue entregables previstos de los disponibles.
- Al terminar, informa qué cambió, qué comprobaste y qué quedó sin ejecutar. Actualiza `MEMORY.md` cuando cambien decisiones, estado o bloqueos relevantes y el README si cambia la forma de ejecutar el proyecto. No guardes credenciales, rutas personales ni conversaciones completas.
