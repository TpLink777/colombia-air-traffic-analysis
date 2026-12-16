<h1 align="center">Tráfico Aéreo Comercial en Colombia</h1>

<p align="center">
  <img src="assets/banner.gif" alt="Portada del proyecto de tráfico aéreo comercial en Colombia" width="100%">
</p>

<p align="center">
  <img alt="Power BI" src="https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?logo=powerbi&logoColor=black">
  <img alt="Power Query" src="https://img.shields.io/badge/Transformaci%C3%B3n-Power%20Query-168B83">
  <img alt="DAX" src="https://img.shields.io/badge/Indicadores-DAX-335C81">
  <img alt="Estado" src="https://img.shields.io/badge/Entregables-Disponibles-168B83">
</p>

Proyecto final del programa **EstudIA — Nivel Básico**, centrado en el análisis de tráfico aéreo comercial origen–destino de Colombia mediante **Power BI Desktop**.

> **Pregunta central:** ¿Cómo se distribuye y evoluciona el transporte aéreo comercial de pasajeros y carga según el tiempo, las rutas y las aerolíneas?

## 👨‍🏫 Guía rápida para el docente

**Los archivos principales de la entrega ya están disponibles en este repositorio.** Se recomienda revisarlos en este orden:

| Orden | Entregable | Acceso | ¿Qué encontrará? |
| --- | --- | --- | --- |
| 1 | **Presentación de sustentación** | [Abrir carpeta `presentation/`](presentation/) · [Archivo PowerPoint](presentation/Tr%C3%A1fico%20A%C3%A9reo%20Comercial%20en%20Colombia%20%E2%80%94%20Sustentaci%C3%B3n%20EstudIA.pptx) | Introducción, metodología, modelo relacional, resultados y conclusiones. |
| 2 | **Dashboard interactivo** | [Descargar `Trafico_Aereo.pbix`](dashboard/Trafico_Aereo.pbix) | Reporte de Power BI, modelo con relaciones, medidas DAX, tarjetas, gráficos y filtros. |
| 3 | **Resultados escritos** | [Leer hallazgos y conclusiones](docs/04_resultados_y_conclusiones.md) | Interpretación de los resultados, limitaciones y conclusiones documentadas. |
| 4 | **Documentación técnica y académica** | [Explorar `docs/`](docs/) | Objetivos, diccionario de datos, metodología y guía del proyecto. |
| 5 | **Datos originales** | [Explorar `data/`](data/) | CSV utilizado como fuente del análisis. |

### ¿Cómo visualizar los entregables?

**Presentación:** entrar a [`presentation/`](presentation/) y abrir **`Tráfico Aéreo Comercial en Colombia — Sustentación EstudIA.pptx`**. Según la compatibilidad de GitHub, puede mostrarse una vista previa o requerir descarga. Para verla completa, descargar el PowerPoint y abrirlo en Microsoft PowerPoint o una herramienta compatible. También existe una [versión editable en Canva](https://canva.link/hfv1gcokl7simo7).

**Dashboard:** entrar a [`dashboard/`](dashboard/), descargar **`Trafico_Aereo.pbix`** y abrirlo en **Power BI Desktop**. El archivo `.pbix` no ofrece una visualización interactiva directamente en GitHub. En Power BI es posible explorar las medidas, las cinco tablas del modelo y las segmentaciones por **año** y **tipo de vuelo**. Se recomienda limpiar selecciones activas antes de revisar los totales generales.

**Documentación:** los archivos Markdown de [`docs/`](docs/) se pueden leer directamente desde GitHub, sin instalar aplicaciones adicionales.

> **Nota de acceso:** este repositorio es privado. Para consultar los archivos desde otra cuenta de GitHub, el docente deberá tener permiso de acceso al repositorio o recibir los archivos de entrega por otro medio.

## 1. Resumen del proyecto

### Objetivo

Transformar datos públicos de transporte aéreo en un dashboard interactivo que permita analizar tendencias temporales, rutas con más pasajeros, distribución por aerolínea, estacionalidad y carga/correo transportados.

### Fuente de datos

| Característica | Descripción |
| --- | --- |
| Conjunto de datos | Tráfico aéreo comercial, origen–destino, Colombia |
| Archivo | CSV original disponible en [`data/`](data/) |
| Registros | **478.010** |
| Columnas originales | **16** |
| Período | **Enero de 2020 a junio de 2026** |
| Variables principales | Pasajeros y carga/correo en kilogramos |
| Dimensiones de análisis | Aerolínea, aeropuertos, año, mes y clasificación del vuelo |

**Precaución temporal:** 2026 tiene información parcial (hasta junio). Su total no es directamente comparable con años completos.

## 2. Herramientas y metodología

| Etapa | Herramienta | Trabajo realizado |
| --- | --- | --- |
| Importación | Power BI Desktop | Incorporación del CSV original |
| Limpieza | Power Query | Conversión correcta del año, tipos numéricos y tratamiento conservador de nulos |
| Modelo relacional | Lucidchart y Power BI | Diseño del DER y construcción de tablas y relaciones |
| Indicadores | DAX | Medidas de pasajeros, carga, participación por aerolínea y promedio mensual |
| Visualización | Power BI | Dashboard con gráficos, tarjetas y segmentaciones interactivas |
| Comunicación | Canva / PowerPoint | Diapositivas de sustentación y conclusiones |

### Modelo de datos

Se implementó un **modelo estrella** inspirado en el [DER diseñado en Lucidchart](https://lucid.app/lucidchart/471b6b1d-a242-4591-bbe9-a840cdb98441/edit):

- **Tabla de hechos:** `Fact_Trafico_Aereo`, con pasajeros, carga/correo y claves de relación.
- **Dimensiones:** `Dim_Aerolinea`, `Dim_Aeropuerto`, `Dim_Tiempo` y `Dim_Clasificacion_Vuelo`.
- **Relaciones:** las dimensiones se conectan con la tabla de hechos mediante claves. La dimensión de aeropuertos interviene dos veces, como **origen** y **destino**; la relación de origen es activa y la de destino es inactiva en el modelo desarrollado.

### Transformaciones y calidad

Se corrigió el campo `Año` (por ejemplo, el texto `2,020` interpretado inicialmente como decimal), se revisaron los tipos numéricos y se recortaron espacios externos en códigos. En la exploración inicial se detectaron **52 nulos en pasajeros** y **70 repeticiones exactas adicionales**. No se reemplazaron automáticamente los valores faltantes por cero ni se eliminaron registros de tráfico sin justificación. Una fila no debe interpretarse necesariamente como un vuelo individual.

## 3. Preguntas que responde el dashboard

1. ¿Cómo evolucionó el número de pasajeros por año?
2. ¿Cuáles son las rutas dirigidas origen → destino con mayor número de pasajeros?
3. ¿Qué aerolíneas transportaron más pasajeros y qué participación tienen?
4. ¿Qué meses muestran un promedio más alto de pasajeros?
5. ¿Qué aerolíneas concentran mayor cantidad de carga y correo?

El dashboard incorpora gráficos de evolución anual, **Top 10 de rutas**, pasajeros por aerolínea, estacionalidad mensual y carga/correo por aerolínea, además de filtros por **año** y **tipo de vuelo**.

## 4. Principales resultados observados

Los siguientes hallazgos fueron identificados por el autor al consultar el dashboard. El total de pasajeros es una cifra **aproximada**, no una transcripción exacta:

| Indicador | Resultado |
| --- | --- |
| Total de pasajeros | Aproximadamente **308 millones** |
| Año con menos pasajeros | **2020** |
| Año con más pasajeros | **2025** |
| Ruta dirigida con más pasajeros | **MDE → BOG** |
| Aerolínea con mayor acumulado de pasajeros | **Avianca** |
| Mes con mayor promedio mensual de pasajeros | **Diciembre** |
| Aerolínea con mayor carga y correo | **TAMPA CARGO S.A.S.** |

El indicador de carga total existe en el dashboard, pero no se documentó su valor numérico exacto. Estos resultados describen el conjunto de datos analizado: no permiten concluir causalidad, rentabilidad o puntualidad.

Para consultar las interpretaciones, las conclusiones y sus límites, ver [**Resultados, hallazgos y conclusiones**](docs/04_resultados_y_conclusiones.md).

## 5. Estructura del repositorio

```text
colombia-air-traffic-analysis/
├── assets/          # Portada visual del proyecto
├── data/            # Fuente CSV original
├── dashboard/
│   └── Trafico_Aereo.pbix
├── docs/
│   ├── 01_alcance_y_objetivos.md
│   ├── 02_fuente_y_diccionario.md
│   ├── 03_metodologia_power_bi.md
│   ├── 04_resultados_y_conclusiones.md
│   └── Proyecto_Final_Nivel_Basico_EstudIA.docx
├── presentation/
│   └── Tráfico Aéreo Comercial en Colombia — Sustentación EstudIA.pptx
├── README.md
└── .gitignore
```

También pueden existir archivos auxiliares de configuración y documentación del trabajo que no forman parte de los entregables evaluables.

## 6. Documentación detallada

| Archivo | Contenido |
| --- | --- |
| [01 — Alcance y objetivos](docs/01_alcance_y_objetivos.md) | Planteamiento del problema, preguntas de negocio y criterios de éxito |
| [02 — Fuente y diccionario](docs/02_fuente_y_diccionario.md) | Estructura del CSV y consideraciones de calidad |
| [03 — Metodología Power BI](docs/03_metodologia_power_bi.md) | Importación, transformación, modelado, DAX y visualización |
| [04 — Resultados y conclusiones](docs/04_resultados_y_conclusiones.md) | Hallazgos observados, interpretaciones, conclusiones y limitaciones |
| [Guía académica original](docs/Proyecto_Final_Nivel_Basico_EstudIA.docx) | Enunciado base del proyecto final |

## 7. Estado de la entrega

- [x] Problema, objetivos y preguntas de análisis definidos.
- [x] Fuente de datos disponible.
- [x] Preparación y transformación de datos en Power Query.
- [x] DER y modelo relacional implementados en Power BI.
- [x] Medidas DAX y dashboard interactivo construidos.
- [x] Resultados y conclusiones documentados.
- [x] Archivo `.pbix` incorporado a `dashboard/`.
- [x] Presentación `.pptx` incorporada a `presentation/`.

## 8. Limitaciones

- **2026 es parcial**, y las comparaciones entre años deben considerar períodos equivalentes.
- Los valores nulos no son necesariamente cero y los registros con cero pasajeros y cero carga no se clasificaron automáticamente como errores.
- Las rutas **MDE → BOG** y **BOG → MDE** son direcciones diferentes.
- El dataset no permite inferir puntualidad, ingresos, rentabilidad ni el número exacto de vuelos individuales a partir de sus filas.
- La interpretación del rendimiento depende de las definiciones y cobertura del CSV.

---

**Contexto académico:** EstudIA — Nivel Básico, Colombia.  
**Enfoque de entrega:** Power BI Desktop, según la indicación de clase; si la guía escrita conserva requisitos adicionales, deben contrastarse con el docente.
