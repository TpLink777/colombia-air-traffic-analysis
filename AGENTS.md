# AGENTS.md — Guía de trabajo del proyecto

## 1. Contexto y objetivo

Proyecto final **EstudIA — Nivel Básico: Tráfico Aéreo Comercial en Colombia**.

El objetivo es entregar una solución **sencilla, funcional y defendible** de análisis descriptivo. La fuente es un CSV de tráfico aéreo comercial origen–destino; el producto principal es un archivo de **Power BI Desktop (.pbix)** con limpieza, modelo relacional, medidas y dashboard, acompañado por una presentación.

**Flujo vigente:** CSV → Power Query → modelo de Power BI → DAX → dashboard → presentación.

Antes de cualquier tarea, consultar `README.md` y, si se discuten requisitos académicos, `docs/Proyecto_Final_Nivel_Basico_EstudIA.docx`. El plan explicado recientemente en clase prioriza Power BI. **No asegurar que se eliminó un requisito escrito de SQL sin confirmación del docente.**

## 2. Cómo colaborar

- Responder en **español**, con explicaciones claras y cortas.
- Priorizar **un paso concreto a la vez**. Dar contexto suficiente, pero evitar investigaciones, informes o arquitecturas que no mejoren la entrega.
- Cuando el estudiante esté practicando, explicar el objetivo, ofrecer pistas y permitir que pruebe antes de mostrar soluciones completas. Si pide «hazlo tú», ejecutar la tarea cuando sea posible.
- No repetir ejercicios ya realizados ni volver al enfoque anterior sin motivo.
- Diferenciar **hechos comprobados**, **suposiciones** y **tareas pendientes**. No marcar un entregable como terminado sin comprobarlo.
- No agregar funciones, dependencias, carpetas o KPIs solo por hacer el proyecto más elaborado.

## 3. Reglas por etapa

### Fuente y Power Query

- Conservar **intacto** el CSV original ubicado en `data/`.
- Importar el archivo desde Power BI Desktop y realizar las transformaciones **en Power Query**.
- Verificar separadores, formatos y tipos, especialmente `Año`, `Número de Mes`, `Pasajeros` y `Carga_Correo (Kg)`.
- Distinguir `null` de cero. No rellenar automáticamente pasajeros faltantes.
- No eliminar duplicados automáticamente: identificar qué representa cada registro y justificar la decisión si afecta los totales.
- Conservar categorías presentes en `Tráfico (N/I)` y `Tipo Vuelo` hasta comprenderlas; no descartarlas por suposiciones.
- Limitar las comprobaciones de calidad a las necesarias para que el análisis y las visualizaciones sean confiables.

### Modelo de datos

- Crear en Power BI las tablas y relaciones **que realmente hagan falta**. Un modelo estrella es una opción, no una razón para multiplicar tablas sin necesidad.
- Definir claramente el nivel de detalle de los registros. La relación origen → destino **no equivale** a destino → origen.
- Comprobar claves únicas en el lado «uno», cardinalidades y dirección de filtros; evitar relaciones ambiguas y sumas infladas.
- El DER entregable será una vista o captura comprensible del **modelo implementado en Power BI**. No tratar el DER de PostgreSQL anterior como modelo final automáticamente.

### DAX y dashboard

Responder las cinco preguntas acordadas:

1. Evolución temporal de pasajeros.
2. Rutas origen–destino más demandadas.
3. Participación de aerolíneas.
4. Estacionalidad mensual.
5. Transporte de carga y correo.

- Crear medidas DAX reutilizables con nombres claros, unidades correctas y totales verificables.
- Diseñar un dashboard legible, con tarjetas, gráficos pertinentes y al menos **dos filtros interactivos** como objetivo de trabajo.
- Comparar períodos equivalentes: **2026 es parcial** según la fuente documentada.
- No afirmar causalidad, rentabilidad ni puntualidad a partir de datos de volumen.

### Presentación y entrega

- Preparar una exposición **breve (objetivo: 5–7 minutos)**: problema, fuente, limpieza, modelo, indicadores, dashboard, hallazgos y limitaciones.
- Guardar el reporte en `dashboard/` y la presentación en `presentation/`, cuando existan.
- Mantener el README congruente con lo **realmente implementado**; no presentar carpetas previstas ni archivos futuros como entregables realizados.

## 4. Repositorio y gestión

- **Jira CAT:** consultar la tarea relevante, conservar su identificador y actualizar el estado solo al verificar criterios de cierre.
- **Git:** revisar archivos existentes antes de editarlos; cambios pequeños y mensajes de commit descriptivos. No borrar datos, recursos ni trabajo del usuario sin comprobar qué contienen.
- Los notebooks y scripts de PostgreSQL de la versión anterior **no son dependencias del proceso actual**. Se conservaron como antecedentes en el historial Git; no recrearlos ni pedir instalar herramientas externas sin necesidad.
- `.atl/`, `AGENTS.md` y `MEMORY.md` son archivos auxiliares de colaboración, **no entregables académicos**.

## 5. Definición práctica de terminado

La tarea se puede dar por finalizada cuando existe **evidencia verificable** de su resultado: transformación guardada en PBIX, relación funcionando, medida validada, gráfico con filtros, archivo versionado o presentación lista. Si todavía no hay prueba, mantenerla pendiente.

**Prioridad general:** cumplir el taller con claridad y calidad, sin complicar el proceso.
