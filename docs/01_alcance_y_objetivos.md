# Alcance y objetivos del proyecto

**Proyecto:** Tráfico Aéreo Comercial en Colombia  
**Programa:** EstudIA — Nivel Básico  
**Enfoque de trabajo:** Power BI Desktop  
**Estado:** alcance definido; análisis y dashboard en construcción.

## 1. Planteamiento del problema

La información pública sobre el tráfico aéreo comercial en Colombia incluye registros de pasajeros y carga por aerolínea, aeropuerto de origen, aeropuerto de destino y período. En un CSV extenso resulta difícil consultar y comparar estos datos sin un proceso de transformación y visualización.

Este proyecto busca organizar esa información en un tablero de Power BI que facilite identificar tendencias, rutas con mayor movimiento, distribución por aerolínea y comportamiento de la carga.

**Pregunta central:** ¿Cómo se distribuye y evoluciona el transporte aéreo comercial de pasajeros y carga en Colombia según el tiempo, las rutas y las aerolíneas?

## 2. Objetivo general

Desarrollar un dashboard interactivo en Power BI, a partir del CSV de tráfico aéreo comercial origen–destino, que permita visualizar y analizar el comportamiento de los pasajeros y de la carga en Colombia.

## 3. Objetivos específicos

1. Importar y transformar el conjunto de datos con Power Query, corrigiendo formatos y tipos que afecten el análisis.
2. Construir en Power BI un modelo de datos con relaciones adecuadas para consultar tiempo, aerolíneas y rutas.
3. Definir medidas DAX que calculen pasajeros y carga y permitan comparar grupos y períodos.
4. Diseñar un dashboard con indicadores, gráficos y filtros interactivos.
5. Comunicar hallazgos comprobables, conclusiones y limitaciones en una presentación breve.

## 4. Preguntas de negocio

| ID | Pregunta que debe responder el dashboard |
| --- | --- |
| Q01 | ¿Cómo evoluciona el total de pasajeros por año y mes? |
| Q02 | ¿Cuáles son las rutas dirigidas origen–destino con más pasajeros? |
| Q03 | ¿Qué participación tienen las aerolíneas en el total de pasajeros? |
| Q04 | ¿Cómo cambia la demanda de pasajeros entre meses? |
| Q05 | ¿Qué rutas y aerolíneas concentran más carga y correo? |

## 5. Alcance

**Incluye:**

- Importación del CSV original en Power BI.
- Limpieza y transformaciones justificadas en Power Query.
- Modelo relacional en Power BI y evidencia visual de sus relaciones.
- Medidas DAX e indicadores necesarios para responder Q01–Q05.
- Dashboard interactivo con filtros de exploración.
- Archivo `.pbix`, presentación y documentación esencial.

**No incluye en el enfoque actual:** extracción automatizada por Python, procesamiento en Colab, carga a PostgreSQL, predicciones, tiempo real, aplicaciones web ni análisis de rentabilidad o puntualidad.

> **Nota académica:** la guía escrita original puede incluir requisitos SQL. El enfoque Power BI corresponde a la indicación reciente de clase; verificar con el docente si esos requisitos continúan vigentes antes de dar la rúbrica por satisfecha.

## 6. Entregables y criterios de éxito

| Entregable | Criterio verificable | Estado |
| --- | --- | --- |
| Dataset cargado | Archivo CSV importado y transformaciones visibles en Power Query | Pendiente |
| Modelo de datos | Relaciones funcionando y sin totales duplicados por la modelación | Pendiente |
| KPIs y visualizaciones | Preguntas Q01–Q05 respondidas con datos del modelo | Pendiente |
| Dashboard | Reporte claro, navegable y con filtros funcionales | Pendiente |
| Presentación | Problema, proceso, resultados, conclusiones y limitaciones explicados | Pendiente |

## 7. Usuarios y utilidad

El producto está dirigido a quien evalúa el proyecto y a personas interesadas en explorar tendencias generales del transporte aéreo. Es un **ejercicio académico**; no se ha desarrollado por encargo de una aerolínea o entidad pública.

## 8. Criterios de interpretación

- Mantener las rutas con dirección: `BOG → MDE` y `MDE → BOG` no son equivalentes.
- Considerar que 2026 contiene un período parcial, de modo que los totales no deben compararse sin ajustar los meses.
- Evitar interpretaciones causales, de rentabilidad o de puntualidad: esas variables no están en el CSV.

**Documentos relacionados:** [README](../README.md), [fuente y diccionario](02_fuente_y_diccionario.md), [metodología Power BI](03_metodologia_power_bi.md).
