# AGENTS.md — Guía de trabajo del proyecto

## 1. Contexto y objetivo

Proyecto final **EstudIA — Nivel Básico: Tráfico Aéreo Comercial en Colombia**.

El objetivo es entregar una solución **sencilla, funcional y defendible** de análisis descriptivo. La fuente es un CSV de tráfico aéreo comercial origen–destino; el producto principal es un archivo de **Power BI Desktop (.pbix)** con limpieza, modelo relacional, medidas y dashboard, acompañado por una presentación.

**Flujo vigente:** CSV → Power Query → modelo de Power BI → DAX → dashboard → presentación.

Antes de cualquier tarea, consultar `README.md` y, si se discuten requisitos académicos, `docs/Proyecto_Final_Nivel_Basico_EstudIA.docx`. El plan explicado recientemente en clase prioriza Power BI. **No asegurar que se eliminó un requisito escrito de SQL sin confirmación del docente.**

## 1.1. Documentación de referencia y prioridades

Consultar el archivo correcto para cada necesidad; **evitar duplicar su contenido en otros documentos**:

| Archivo | Uso |
| --- | --- |
| `README.md` | Visión general, instrucciones para abrir el proyecto y estado público. |
| `docs/01_alcance_y_objetivos.md` | Problema, objetivos, cinco preguntas de negocio, alcance y criterios de entrega. |
| `docs/02_fuente_y_diccionario.md` | Descripción y 16 columnas originales, tipos previstos y precauciones de calidad. Los tipos definitivos siguen pendientes de Power Query. |
| `docs/03_metodologia_power_bi.md` | Procedimiento de importación, transformación, modelo, DAX, dashboard, pruebas y sustentación. Es un **plan**, no evidencia de ejecución. |
| `docs/Proyecto_Final_Nivel_Basico_EstudIA.docx` | Guía académica original; confirmar con el docente posibles diferencias con la indicación de hacer el trabajo en Power BI. |
| `MEMORY.md` | Avances verificables, decisiones recientes, próximos pasos y cuestiones abiertas. |

**Orden para tomar decisiones:** requisito académico confirmado → alcance acordado → evidencia en archivos/PBIX → documentación del proceso. Si hay contradicciones, explicarlas antes de modificarlas.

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

### Documentación durante el desarrollo

- Los tres documentos de base de `docs/` **ya están creados**. Actualizarlos cuando cambie el alcance, el diccionario efectivo o el procedimiento, en lugar de generar documentos redundantes.
- En `docs/02_fuente_y_diccionario.md`, distinguir tipos **propuestos** de tipos **aplicados** y resultados exploratorios preliminares de resultados finales.
- En `docs/03_metodologia_power_bi.md`, marcar tareas como completadas solo con evidencia en Power BI.
- **Reservar la documentación de resultados, hallazgos y conclusiones para el cierre del dashboard**. Nunca escribir resultados hipotéticos como hechos ni adelantar cifras que aún no hayan sido validadas.
- Mantener enlaces relativos correctos y sincronizar los cambios de alcance con `README.md`, `AGENTS.md` y `MEMORY.md` cuando corresponda.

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
