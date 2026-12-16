# Metodología de implementación en Power BI

**Estado:** procedimiento planificado; las etapas no deben marcarse realizadas hasta verificar el archivo `.pbix`.

## 1. Herramientas

- **Power BI Desktop:** aplicación principal de trabajo y archivo final `.pbix`.
- **Power Query:** importación, transformación de columnas y preparación de consultas.
- **Vista Modelo de Power BI:** tablas, cardinalidad y relaciones.
- **DAX:** medidas y cálculos para los KPIs.
- **PowerPoint:** presentación final.

No se requiere una base PostgreSQL ni notebooks de Python en el flujo adoptado.

## 2. Fase A — Importación y preparación

1. Abrir Power BI Desktop y seleccionar **Obtener datos → Texto/CSV**.
2. Elegir el CSV original de `data/` y abrir **Transformar datos**.
3. Comprobar encabezados, número de columnas y lectura de texto/números.
4. Aplicar las transformaciones **imprescindibles** en Power Query: tipos correctos, año, mes, campos numéricos y texto.
5. Revisar valores nulos, errores y repeticiones exactas sin aplicar eliminaciones automáticas.
6. Confirmar que la tabla se cargue y que los cambios sean reproducibles como pasos de consulta.

**Evidencia al finalizar:** pasos de Power Query y datos cargados sin errores relevantes.

## 3. Fase B — Modelo relacional / DER

1. Identificar la tabla de hechos (métricas de pasajeros y carga) y las dimensiones necesarias para las preguntas de negocio.
2. Considerar dimensiones de tiempo, aerolínea y aeropuertos de origen y destino cuando aporten al análisis.
3. Preparar claves únicas para el lado «uno» de cada relación.
4. Crear relaciones en la **vista Modelo**, revisar cardinalidad y dirección de filtros.
5. Comprobar que el uso de dimensiones no provoque duplicación de pasajeros o carga.

**Decisión de diseño pendiente:** elegir la estructura final según los datos reales y las relaciones que funcionen en Power BI. El DER antiguo de PostgreSQL no se considera automáticamente el modelo definitivo.

**Evidencia al finalizar:** captura de la vista Modelo y una comprobación sencilla de totales.

## 4. Fase C — Medidas DAX

Crear primero las medidas base:

- **Total Pasajeros:** suma de pasajeros conocidos.
- **Total Carga (kg):** suma de carga y correo.

Después, añadir solo las necesarias para responder las cinco preguntas definidas en [alcance y objetivos](01_alcance_y_objetivos.md), por ejemplo cuota por aerolínea y evolución por período.

**Criterio:** las medidas deben producir valores coherentes con la tabla base y reaccionar correctamente a los filtros. No inventar fórmulas definitivas antes de conocer nombres finales de tablas y columnas.

## 5. Fase D — Dashboard

Diseñar una vista ejecutiva que responda:

1. Evolución temporal de pasajeros.
2. Rutas con más pasajeros.
3. Distribución por aerolínea.
4. Estacionalidad mensual.
5. Carga y correo.

Se propone usar tarjetas y gráficos adecuados a cada pregunta, con al menos **dos segmentadores funcionales** (por ejemplo, período y aerolínea). Los filtros concretos se determinarán al construir el informe.

Verificar etiquetas, unidades, orden de los meses y coherencia de cifras. Si se comparan años, reconocer que **2026 es parcial**.

**Evidencia al finalizar:** archivo `.pbix` en `dashboard/` con interacciones comprobadas.

## 6. Fase E — Presentación y entrega

Preparar una presentación breve —objetivo de **5 a 7 minutos**— con:

- Problema y objetivo.
- Fuente de datos y transformaciones relevantes.
- Modelo de datos en Power BI.
- Indicadores y recorrido por el dashboard.
- Hallazgos, limitaciones y conclusiones **basados en resultados reales**.

Guardar la presentación en `presentation/`. Confirmar al final los requisitos formales de la evaluación.

## 7. Criterios de revisión final

- [ ] CSV cargado sin alteraciones de la fuente.
- [ ] Transformaciones necesarias guardadas en Power Query.
- [ ] Relaciones del modelo creadas y revisadas.
- [ ] Indicadores calculados y validados.
- [ ] Dashboard con las preguntas respondidas y filtros funcionales.
- [ ] Archivo `.pbix` disponible para abrir.
- [ ] Presentación lista y coherente con el tablero.
- [ ] Requisitos académicos pendientes de aclaración contrastados con el docente.

## 8. Documentación reservada para el final

**No redactar resultados inventados o esperados como si ya hubieran sido comprobados.** Cuando el tablero esté construido, se documentarán aparte las transformaciones realmente aplicadas, las cifras observadas, los hallazgos, las conclusiones y las limitaciones del análisis.

Documentos relacionados: [README](../README.md) · [diccionario de datos](02_fuente_y_diccionario.md) · [alcance](01_alcance_y_objetivos.md).
