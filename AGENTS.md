# Instrucciones para colaboradores y asistentes de IA

Este repositorio corresponde al proyecto académico **Tráfico Aéreo Comercial en Colombia** (EstudIA, nivel básico). Responde en español, explica cambios de forma sencilla y prioriza el alcance del taller.

## Flujo vigente

CSV original → Power Query → modelo relacional en Power BI → medidas DAX → dashboard → presentación.

## Principios

- Consultar el `README.md` y la guía académica en `docs/` antes de cambiar el alcance.
- No exigir Python, notebooks, PostgreSQL ni scripts SQL como pasos del flujo actual, salvo confirmación expresa del docente.
- Mantener sin modificaciones el CSV original de `data/`.
- Hacer la limpieza dentro de Power Query; no reemplazar valores nulos por cero ni eliminar duplicados sin justificarlo.
- Construir relaciones y verificar cardinalidad y filtros en la vista Modelo de Power BI. Distinguir aeropuerto de origen del de destino.
- Crear únicamente las medidas DAX y visualizaciones necesarias para responder las cinco preguntas de negocio del README.
- Guardar el `.pbix` en `dashboard/` y la presentación en `presentation/`.
- Evitar documentación extensa, sobreingeniería y tareas ajenas al taller.
- No sobrescribir archivos del usuario ni borrar contenido nuevo sin inspeccionarlo. Revisar el historial Git cuando sea necesario.

## Entrega

PBIX funcional con limpieza, modelo, KPIs y dashboard; una presentación clara y README actualizado. Verificar por separado si el docente mantiene el requisito SQL de la guía escrita.
