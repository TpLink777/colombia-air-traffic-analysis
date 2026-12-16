# MEMORY.md — Estado del proyecto

**Última revisión:** 15 de diciembre de 2026.  
**Fecha de entrega prevista:** 17 de diciembre de 2026.  
**Proyecto Jira:** CAT.  
**Repositorio:** `TpLink777/colombia-air-traffic-analysis` (rama `main`, privado).

> Este archivo registra el **estado comprobado** y los próximos pasos. No sustituye al README (alcance y presentación pública) ni a AGENTS.md (reglas de trabajo). Actualizarlo cuando se complete una actividad, sin convertir planes en resultados.

## 1. Decisión de alcance

El docente explicó que el trabajo puede centrarse en **Power BI**, incluyendo limpieza y transformación de datos, modelo relacional/DER, indicadores, dashboard y presentación.

**Flujo adoptado:** CSV → Power Query → modelo de Power BI → DAX → dashboard → presentación.

El enfoque anterior —Colab/Pandas → PostgreSQL → SQL → Power BI— se descartó como flujo principal para evitar complejidad innecesaria. Los artefactos históricos de notebook y SQL se retiraron de la rama principal y son recuperables desde el historial Git.

**Punto por confirmar:** la guía académica original mencionaba requisitos de SQL. No afirmar que fueron anulados formalmente hasta verificarlo con el docente.

## 2. Problema y preguntas de negocio

**Pregunta central:** ¿cómo se distribuye y evoluciona el tráfico comercial de pasajeros y carga en Colombia por tiempo, rutas y aerolíneas?

Preguntas acordadas:

1. Evolución de pasajeros por año y mes.
2. Rutas dirigidas origen–destino con más pasajeros.
3. Participación de aerolíneas en los pasajeros.
4. Estacionalidad mensual.
5. Rutas y aerolíneas con más carga y correo.

Indicadores iniciales: total pasajeros, total carga en kg, pasajeros por ruta, participación por aerolínea y tendencia temporal. Las fórmulas DAX definitivas están **pendientes**.

## 3. Datos y hallazgos preliminares

| Aspecto | Información |
| --- | --- |
| Fuente | CSV original en `data/` |
| Tamaño original | 478.010 filas y 16 columnas |
| Cobertura | 2020 a junio de 2026; 2026 parcial |
| Pasajeros faltantes | 52 registros con valor nulo |
| Duplicaciones exactas | 70 apariciones adicionales; 70 pares idénticos detectados |
| Años con duplicaciones | 2020 y 2021 |
| Campos clave | `Año`, `Número de Mes`, `Sigla Empresa`, `Origen`, `Destino`, `Pasajeros`, `Carga_Correo (Kg)` |

Estos datos proceden de la exploración inicial. **No se ha acordado todavía** una política definitiva de eliminación de duplicados o imputación de pasajeros. Mantener el CSV sin modificar. Diferenciar `null` y cero.

## 4. Documentación base creada

Los siguientes archivos **ya fueron creados y guardados en GitHub**:

| Archivo | Contenido | Estado |
| --- | --- | --- |
| `docs/01_alcance_y_objetivos.md` | Problema, objetivos, preguntas Q01–Q05, límites y entregables | Creado; alcance definido |
| `docs/02_fuente_y_diccionario.md` | Fuente, 16 columnas originales, tipos **propuestos** y precauciones de calidad | Creado; verificar tipos definitivos al trabajar en Power Query |
| `docs/03_metodologia_power_bi.md` | Pasos y criterios de aceptación de Power Query, modelo relacional, DAX, dashboard y presentación | Creado como **plan**, ejecución pendiente |
| `docs/Proyecto_Final_Nivel_Basico_EstudIA.docx` | Guía académica original | Conservada |

El `README.md` enlaza los tres documentos nuevos. **La documentación de resultados, hallazgos, conclusiones y transformaciones realmente ejecutadas se realizará al terminar el dashboard**, con cifras y capturas comprobadas. No confundir documentos metodológicos terminados con implementación Power BI completada.

## 5. Estado verificable

| Área | Estado al 15/12/2026 | Próximo resultado |
| --- | --- | --- |
| Alcance y preguntas | Definidos | Mantener consistencia con la rúbrica |
| Jira CAT | Reorganizado alrededor de Power BI | Ejecutar y cerrar tickets con evidencia |
| Repositorio GitHub | README y archivos de guía adaptados; fuente y guía conservadas | Guardar los entregables finales |\n| Documentación base | **Completada**: alcance, diccionario inicial y metodología en `docs/`; enlazados desde README | Actualizar solo con cambios reales; reservar resultados para el cierre |
| Exploración previa | CSV revisado en Colab; solo como referencia | No repetir un EDA exhaustivo |
| Power Query | **Pendiente** | Importar y aplicar transformaciones necesarias |
| Modelo relacional Power BI | **Pendiente** | Construir relaciones y comprobar totales |
| Medidas DAX | **Pendiente** | Crear y validar KPIs |
| Dashboard PBIX | **Pendiente** | Gráficos y filtros interactivos |
| Presentación | **Pendiente** | Explicar método y resultados |

Los archivos `dashboard/` y `presentation/` pueden no existir aún en GitHub porque las carpetas vacías no se versionan.

## 6. Próxima acción concreta

**Iniciar en Power BI Desktop**:

1. Abrir **Obtener datos → Texto/CSV**.
2. Seleccionar el archivo de `data/`.
3. Elegir **Transformar datos** y comprobar la vista previa, columnas y tipos.
4. Hacer solo la limpieza imprescindible antes de modelar.

Trabajar de manera incremental y verificar cada avance antes de pasar al siguiente paso.

## 7. Reglas y límites prácticos

- No reintroducir Pandas, PostgreSQL ni SQL externo sin razón académica o técnica justificada.
- No convertir el taller en una investigación extensa de calidad de datos.
- No eliminar duplicaciones, asumir códigos o rellenar nulos sin criterio.
- No presentar el modelo anterior de PostgreSQL como si ya estuviera implementado en Power BI.
- La documentación base ya existe; no crear archivos duplicados para repetir el alcance, el diccionario o la metodología.\n- Documentar decisiones de limpieza, relaciones y medidas una vez realizadas. Los resultados, hallazgos y conclusiones se documentan al final, con evidencia del dashboard.
- No comparar directamente 2026 parcial con años completos ni confundir rutas inversas.
- Corregir este archivo cuando cambie el estado real; registrar fechas y evitar afirmaciones no verificadas.
