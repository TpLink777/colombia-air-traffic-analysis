# Estado breve del proyecto

Actualización: 15 de diciembre de 2026.

## Alcance actual

Proyecto EstudIA de análisis descriptivo de transporte aéreo comercial de Colombia.

**Flujo principal:** archivo CSV → Power Query → modelo de datos en Power BI Desktop → DAX → dashboard → presentación.

La metodología previa utilizaba Colab/Pandas, PostgreSQL y SQL; esos artefactos se retiraron de la rama principal al simplificar el proyecto, pero siguen disponibles en el historial Git. No deben proponerse como requisitos nuevos sin verificarlo con el docente.

## Información comprobada

- Fuente CSV con 478.010 filas y 16 columnas.
- Datos entre 2020 y junio de 2026; 2026 parcial.
- 52 valores nulos en pasajeros y 70 registros idénticos adicionales identificados en la exploración.
- Preguntas de negocio: evolución de pasajeros, rutas más demandadas, participación de aerolíneas, estacionalidad y transporte de carga.

## Pendientes

1. Importar CSV a Power BI Desktop y limpiar lo necesario con Power Query.
2. Crear las tablas y relaciones adecuadas en la vista Modelo.
3. Construir medidas DAX y visualizaciones con filtros.
4. Guardar el PBIX en `dashboard/` y la presentación en `presentation/`.
5. Revisar que el README y la entrega coincidan con lo explicado por el docente.

**Plazo comunicado:** 17 de diciembre de 2026.

## Reglas de trabajo

Mantener el CSV original intacto. No borrar duplicados ni sustituir nulos por cero de forma automática. Priorizar un resultado demostrable y sencillo, evitando análisis innecesarios.
