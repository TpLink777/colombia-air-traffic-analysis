# Memoria del proyecto

Última revisión del repositorio local — 15 de diciembre de 2026.

## Objetivo y alcance

Proyecto final de EstudIA, nivel básico. La pregunta central es cómo se distribuye y evoluciona el transporte aéreo comercial de pasajeros y carga en Colombia según el tiempo, las rutas y las aerolíneas.

El flujo previsto es CSV → Pandas → tablas limpias → PostgreSQL → Power BI. El análisis es descriptivo. Los datos no permiten inferir rentabilidad, capacidad, puntualidad ni causalidad. Quedan fuera del alcance actual los pronósticos, el aprendizaje automático, las aplicaciones, los datos en vivo y una tabla adicional de preparación.

## Estado comprobado y próximos pasos

| Hito | Evidencia local | Trabajo pendiente |
| --- | --- | --- |
| 1. Definición y modelo | El README contiene preguntas, seis KPI y el diagrama. `sql/Transporte_Aereo.sql` define cinco tablas. | Completar `docs/01_project_scope.md` y `docs/02_business_questions.md`. Revisar atributos y cardinalidades contra la guía. |
| 2. Preparación | `notebooks/Exploracion_Transporte_Aereo.ipynb` contiene la lectura y validación de CAT-17. El árbol del README aún indica que la carpeta está vacía. | Perfilar claves, nulos y duplicados, documentar reglas, exportar a `data/processed/` y verificar la carga. |
| 3. Análisis | En `sql/` solo se encontró el DDL. | Implementar y validar las cinco consultas documentadas. |
| 4. Comunicación | `dashboard/` y `presentation/` están vacíos. | Construir el tablero y preparar una sustentación de 5 a 7 minutos con hallazgos y recomendaciones. |

Si no hay una tarea priorizada, el siguiente paso sugerido es completar los dos documentos del hito 1. La presencia de código no acredita su ejecución ni el cierre de una tarea CAT.

La modalidad no consta en los archivos revisados. La guía pide una vista con al menos dos segmentadores en modalidad individual y dos vistas con filtros cruzados y reparto de roles en modalidad grupal. Confirmar la modalidad antes de cerrar el tablero.

## Fuente y controles de referencia

El CSV original está directamente en `data/`. El notebook contiene su nombre exacto con fecha `20261119`, usa coma y `utf-8-sig`. Desde `notebooks/`, seleccionar `FUENTE = "local"` y `CARPETA_LOCAL = Path("../data")`. En Colab, el modo predeterminado `sesion` busca el archivo en `/content`. La opción `drive` usa una carpeta configurable.

Para esta versión, el notebook exige 478 010 filas y 16 columnas. El README reporta enero de 2020 a junio de 2026, 52 pasajeros vacíos, 1 322 códigos de aeropuerto y 13 876 rutas dirigidas. Son referencias documentadas pendientes de recalcular si cambia la fuente.

## Preguntas y reglas de cálculo

| Pregunta | Indicadores y criterios |
| --- | --- |
| Q01 · Evolución | KPI-01 suma pasajeros conocidos. KPI-02 calcula 100 × (actual − anterior) / anterior solo si el anterior es positivo. Comparar enero–junio de 2026 con enero–junio de 2025. |
| Q02 · Rutas | KPI-03 ordena por pasajeros. A → B y B → A son rutas distintas. |
| Q03 · Aerolíneas | KPI-04 divide pasajeros de cada aerolínea entre pasajeros del universo filtrado y multiplica por 100. Mantener los mismos filtros de período y ruta en el denominador. |
| Q04 · Estacionalidad | KPI-05 mide demanda mensual e índice de promedio mensual sobre promedio global × 100. Documentar los años incluidos para evitar sesgos por 2026 parcial. |
| Q05 · Carga | KPI-06 suma carga y correo en kg por ruta, aerolínea y período. |

## Decisiones y riesgos de carga

- `dim_aerolinea` exige una fila por sigla. El README registra 162 siglas y 169 pares sigla–nombre. Identificar las variantes y documentar la elección del nombre antes de cargar. Revisar también nombres, ciudades y países por código en `dim_aeropuerto`.
- `dim_tiempo` identifica año y mes. `dim_clasificacion_vuelo` identifica tráfico y tipo de vuelo. Validar el significado de N/I/E y T/C/R/A antes de agrupar o excluir categorías.
- `fact_trafico_aereo` relaciona aerolínea, origen, destino, período y clasificación. El DDL no exige unicidad de esa combinación. Verificar el detalle real de las filas antes de decidir si se agregan.
- Los pasajeros desconocidos se conservan como NULL. La carga es obligatoria con dos decimales. Ambas métricas admiten cero y rechazan negativos.
- El DDL empieza con `CREATE DATABASE`, que no cambia la conexión. Repetir la creación produce un error. Para una instalación nueva con permisos adecuados, desde la raíz en PowerShell, ejecutar por separado y continuar solo si el primer comando tuvo éxito.

```powershell
psql -U postgres -d postgres -v ON_ERROR_STOP=1 -c "CREATE DATABASE transporte_aereo;"
Get-Content -Encoding UTF8 sql/Transporte_Aereo.sql | Select-Object -Skip 1 | psql -U postgres -d transporte_aereo -v ON_ERROR_STOP=1 -1 -f -
```

Si la base ya existe, revisar su esquema antes de aplicar el segundo comando. Este procedimiento depende de que la primera línea siga siendo la creación de la base. Las cláusulas IF NOT EXISTS no migran tablas existentes.
