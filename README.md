<h1 align="center">Tráfico Aéreo Comercial en Colombia</h1>

<p align="center">
  <img src="assets/banner.gif" alt="Portada animada: mapa de puntos de Colombia con rutas aéreas y el título Tráfico Aéreo Comercial en Colombia" width="100%">
</p>

<p align="center">
  <img alt="Lenguaje: Python" src="https://img.shields.io/badge/Lenguaje-Python-3776AB?logo=python&logoColor=white">
  <img alt="Análisis: Pandas" src="https://img.shields.io/badge/An%C3%A1lisis-Pandas-150458?logo=pandas&logoColor=white">
  <img alt="Base de datos: PostgreSQL" src="https://img.shields.io/badge/Base%20de%20datos-PostgreSQL-4169E1?logo=postgresql&logoColor=white">
  <img alt="Visualización: Power BI" src="https://img.shields.io/badge/Visualizaci%C3%B3n-Power%20BI-F2C811?logo=powerbi&logoColor=black">
  <img alt="Estado: en progreso" src="https://img.shields.io/badge/Estado-En%20progreso-F59E0B">
</p>

Proyecto final del programa **EstudIA — Nivel Básico** (Alcaldía de Medellín · Nodo EAFIT · Corporación Gilberto Echeverri Mejía). Convierte el CSV público de tráfico aéreo comercial origen–destino de Colombia en un modelo estrella en PostgreSQL, consultas SQL y un tablero en Power BI para analizar pasajeros, rutas, aerolíneas, estacionalidad y carga.

> **Pregunta central**
>
> ¿Cómo se distribuye y evoluciona el transporte aéreo comercial de pasajeros y carga en Colombia según el tiempo, las rutas y las aerolíneas?

## Empieza por aquí

| Si eres… | Te conviene leer |
| --- | --- |
| Docente o evaluador | [Qué es este proyecto](#qué-es-este-proyecto) · [Preguntas y KPIs](#preguntas-de-negocio-y-kpis) · [Estado del proyecto](#estado-del-proyecto) |
| Analista de datos | [El dataset](#el-dataset) · [Modelo de datos](#modelo-de-datos) · [Decisiones y limitaciones](#decisiones-y-limitaciones) |
| Colaborador | [Estructura del repositorio](#estructura-del-repositorio) · [Cómo ejecutarlo](#cómo-ejecutarlo) · [Documentación](#documentación) |

## Qué es este proyecto

Los registros públicos de transporte aéreo contienen pasajeros y carga por aerolínea, ruta, período y clasificación de vuelo, pero en un archivo plano no responden preguntas de negocio por sí solos. Este proyecto lo transforma en una solución analítica reproducible:

| Componente | Qué aporta | Dónde vive |
| --- | --- | --- |
| Limpieza de datos | Reglas reproducibles sobre el CSV original, sin alterarlo | `notebooks/` · `data/processed/` |
| Modelo estrella | Cuatro dimensiones y una tabla de hechos en PostgreSQL | `sql/Transporte_Aereo.sql` |
| Análisis SQL | Cinco consultas que responden Q01–Q05 | `sql/` |
| Tablero | Vista ejecutiva en Power BI con al menos dos filtros | `dashboard/` |

## El dataset

| Dato | Valor |
| --- | --- |
| Archivo original | `data/Transporte_Aéreo_Comercial_–_Tráfico_Origen‑Destino_(Colombia)_20261119.csv` |
| Tamaño | 478 010 filas × 16 columnas |
| Cobertura | Enero de 2020 – junio de 2026 (**2026 parcial**) |
| Aerolíneas | 162 siglas (169 combinaciones sigla–nombre) |
| Aeropuertos | 1 322 códigos de aeropuerto |
| Rutas | 13 876 rutas origen–destino dirigidas |
| Métricas | `Pasajeros` (52 valores vacíos) y `Carga_Correo (Kg)` |

Cifras calculadas sobre el archivo original sin transformar.

| Grupo | Columnas |
| --- | --- |
| Aerolínea | `Sigla Empresa`, `Nombre` |
| Tiempo | `Año`, `Número de Mes` |
| Ruta | `Origen`, `Nombre Origen`, `Ciudad Origen`, `Pais Origen`, `Destino`, `Nombre Destino`, `Ciudad Destino`, `Pais Destino` |
| Clasificación | `Tráfico (N/I)`: `N`, `I`, `E` · `Tipo Vuelo`: `T`, `C`, `R`, `A` |
| Métricas | `Pasajeros`, `Carga_Correo (Kg)` |

> **Nota:** el archivo original no se modifica; los derivados se guardan en `data/processed/`. El significado de los códigos `N`/`I`/`E` y `T`/`C`/`R`/`A` se valida antes de excluir o agrupar categorías.

## Preguntas de negocio y KPIs

| ID | Pregunta de negocio |
| --- | --- |
| Q01 | ¿Cómo evoluciona el total de pasajeros por año y mes? |
| Q02 | ¿Qué rutas origen–destino concentran el mayor número de pasajeros? |
| Q03 | ¿Cómo se distribuye el tráfico de pasajeros entre aerolíneas? |
| Q04 | ¿Qué meses presentan mayor o menor demanda (estacionalidad)? |
| Q05 | ¿Qué rutas y aerolíneas concentran más carga y correo transportados? |

| KPI | Indicador | Definición operacional | Unidad |
| --- | --- | --- | --- |
| KPI-01 | Pasajeros totales | `SUM(pasajeros)` ignorando NULL (no equivalen a 0) | personas |
| KPI-02 | Variación interanual | 100 × (actual − anterior) / anterior, con denominador > 0 y períodos comparables | % |
| KPI-03 | Pasajeros por ruta y ranking | `SUM(pasajeros)` por origen–destino, conservando la direccionalidad de la ruta; Top N | personas |
| KPI-04 | Participación por aerolínea | 100 × pasajeros de la aerolínea / pasajeros del universo filtrado | % |
| KPI-05 | Demanda mensual e índice estacional | `SUM(pasajeros)` por número de mes; índice = promedio mensual / promedio global × 100 | personas / índice |
| KPI-06 | Carga y correo transportados | `SUM(carga_correo_kg)` por ruta, aerolínea, año y mes | kg |

## Modelo de datos

Modelo estrella de cinco tablas: cuatro dimensiones y una tabla de hechos con cinco claves foráneas.

```mermaid
erDiagram
    dim_aerolinea ||--o{ fact_trafico_aereo : "id_aerolinea"
    dim_aeropuerto ||--o{ fact_trafico_aereo : "id_aeropuerto_origen"
    dim_aeropuerto ||--o{ fact_trafico_aereo : "id_aeropuerto_destino"
    dim_tiempo ||--o{ fact_trafico_aereo : "id_tiempo"
    dim_clasificacion_vuelo ||--o{ fact_trafico_aereo : "id_clasificacion"

    dim_aerolinea {
        int aerolinea_id PK
        varchar sigla_empresa UK
        varchar nombre
    }
    dim_aeropuerto {
        int aeropuerto_id PK
        varchar codigo UK
        varchar nombre
        varchar ciudad
        varchar pais
    }
    dim_tiempo {
        int tiempo_id PK
        smallint anio
        smallint mes
    }
    dim_clasificacion_vuelo {
        int clasificacion_id PK
        char trafico_ni
        char tipo_vuelo
    }
    fact_trafico_aereo {
        bigint trafico_id PK
        bigint pasajeros
        decimal carga_correo_kg
        int id_aerolinea FK
        int id_aeropuerto_origen FK
        int id_aeropuerto_destino FK
        int id_tiempo FK
        int id_clasificacion FK
    }
```

| Tabla | Rol | Columnas y restricciones principales |
| --- | --- | --- |
| `dim_aerolinea` | Catálogo de aerolíneas | `aerolinea_id` PK · `sigla_empresa` UNIQUE · `nombre` |
| `dim_aeropuerto` | Catálogo de aeropuertos | `aeropuerto_id` PK · `codigo` UNIQUE · `nombre`, `ciudad`, `pais` |
| `dim_tiempo` | Grano año–mes | `tiempo_id` PK · `(anio, mes)` UNIQUE · `mes` entre 1 y 12 |
| `dim_clasificacion_vuelo` | Clasificación del vuelo | `clasificacion_id` PK · `(trafico_ni, tipo_vuelo)` UNIQUE |
| `fact_trafico_aereo` | Hechos de tráfico | `trafico_id` PK · `pasajeros` ≥ 0 (admite NULL) · `carga_correo_kg` ≥ 0 · cinco claves foráneas |

El DDL completo está en [`sql/Transporte_Aereo.sql`](sql/Transporte_Aereo.sql).

## Estructura del repositorio

```text
colombia-air-traffic-analysis/
├── assets/
│   ├── banner.gif            # Portada animada del README
│   └── banner.png            # Versión estática de la portada
├── data/
│   ├── raw/                  # Vacío: reservado para copia sin procesar
│   ├── processed/            # Vacío: tablas limpias para PostgreSQL
│   └── Transporte_Aéreo_Comercial_–_Tráfico_Origen‑Destino_(Colombia)_20261119.csv
├── dashboard/                # Vacío: tablero de Power BI
├── docs/
│   └── Proyecto_Final_Nivel_Basico_EstudIA.docx   # Guía del proyecto final
├── notebooks/                # Vacío: EDA y limpieza con Pandas
├── presentation/             # Vacío: sustentación final
├── scripts/
│   └── generate_banner.py    # Genera la portada del README
├── sql/
│   └── Transporte_Aereo.sql  # DDL del modelo estrella
├── .gitignore
└── README.md
```

## Cómo ejecutarlo

| # | Paso | Estado | Cómo |
| --- | --- | --- | --- |
| 1 | Crear la base y las tablas | Disponible | `psql -U postgres -c "CREATE DATABASE transporte_aereo;"` y luego `psql -U postgres -d transporte_aereo -f sql/Transporte_Aereo.sql` |
| 2 | Limpiar y cargar los datos | Pendiente | Notebooks en `notebooks/` → `data/processed/` → PostgreSQL |
| 3 | Ejecutar las consultas Q01–Q05 | Pendiente | Scripts SQL en `sql/` |
| 4 | Abrir el tablero | Pendiente | Archivo de Power BI en `dashboard/` |
| 5 | Regenerar la portada (opcional) | Disponible | `python scripts/generate_banner.py` (requiere Pillow) |

> **Nota:** `sql/Transporte_Aereo.sql` empieza con `CREATE DATABASE transporte_aereo;`. Si creas la base antes con el primer comando, esa línea solo devuelve un aviso y el resto del script crea las cinco tablas en la base indicada con `-d`.

## Estado del proyecto

| Hito | Entregable | Estado |
| --- | --- | --- |
| 1 · Semana 1 | Definición, pregunta de negocio, KPIs y DER | En progreso: definición y KPIs resumidos aquí, DDL y DER creados; faltan los documentos de alcance y preguntas |
| 2 · Semana 2 | Limpieza y preparación de datos | Pendiente |
| 3 · Semana 3 | Consultas SQL analíticas | Pendiente |
| 4 · Semanas 4 y 5 | Tablero BI y sustentación | Pendiente |

## Decisiones y limitaciones

- **2026 es un año parcial** (enero–junio): no se compara su total con años completos; las comparaciones usan tramos equivalentes.
- **Los pasajeros vacíos son desconocidos**, no cero; se excluyen de las sumas sin reemplazarlos.
- **El dataset mide volumen y distribución**, no rentabilidad, puntualidad, capacidad ni relaciones causales.
- **El archivo original permanece intacto**; toda transformación se documenta y se guarda en `data/processed/`.
- **Fuera de alcance:** pronósticos o machine learning, API, sitio web o app móvil, datos en tiempo real, costos o ingresos, y una tabla staging adicional.
- **Proyecto académico demostrativo:** no fue encargado por una aerolínea ni por una entidad específica.

## Documentación

| Documento | Contenido | Estado |
| --- | --- | --- |
| [`docs/Proyecto_Final_Nivel_Basico_EstudIA.docx`](docs/Proyecto_Final_Nivel_Basico_EstudIA.docx) | Guía y parámetros del proyecto final EstudIA | Disponible |
| [`sql/Transporte_Aereo.sql`](sql/Transporte_Aereo.sql) | DDL PostgreSQL: base y modelo estrella | Disponible |
| `data/…20261119.csv` | Dataset original de tráfico aéreo origen–destino | Disponible |
| `docs/01_project_scope.md` | Documento de alcance del proyecto | Pendiente |
| `docs/02_business_questions.md` | Preguntas de negocio y catálogo de KPIs ampliado | Pendiente |

## Créditos

- **Contexto académico:** Proyecto Final — EstudIA Nivel Básico, Alcaldía de Medellín · Nodo EAFIT · Corporación Gilberto Echeverri Mejía.
- **Fuente de datos:** dataset público de transporte aéreo comercial origen–destino de Colombia.
- **Portada:** generada programáticamente con `scripts/generate_banner.py` (Python + Pillow).
