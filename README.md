<h1 align="center">Tráfico Aéreo Comercial en Colombia</h1>

<p align="center">
  <img src="assets/banner.gif" alt="Portada del proyecto de tráfico aéreo comercial en Colombia" width="100%">
</p>

<p align="center">
  <img alt="Power BI" src="https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?logo=powerbi&logoColor=black">
  <img alt="Power Query" src="https://img.shields.io/badge/Limpieza-Power%20Query-168B83">
  <img alt="DAX" src="https://img.shields.io/badge/An%C3%A1lisis-DAX-335C81">
  <img alt="Estado" src="https://img.shields.io/badge/Estado-Dashboard%20completado-168B83">
</p>

Proyecto final del programa **EstudIA — Nivel Básico**. Análisis del tráfico aéreo comercial origen–destino de Colombia mediante **Power BI Desktop**.

> **Pregunta central:** ¿Cómo se distribuye y evoluciona el transporte aéreo comercial de pasajeros y carga según el tiempo, las rutas y las aerolíneas?

## Objetivo

Transformar los datos públicos de transporte aéreo en un dashboard interactivo que permita comprender tendencias, identificar las rutas con más pasajeros y analizar las aerolíneas y la carga transportada.

## Herramientas y proceso

| Etapa | Herramienta | Resultado |
| --- | --- | --- |
| Importación del CSV | Power BI Desktop | Datos disponibles para transformar |
| Limpieza de datos | Power Query | Columnas y tipos de datos preparados |
| Modelo relacional (DER) | Vista Modelo de Power BI | Tablas y relaciones |
| Indicadores | DAX | Medidas para responder preguntas de negocio |
| Visualización | Power BI | Dashboard con filtros |
| Sustentación | PowerPoint | Presentación y conclusiones |

La limpieza y el modelado se realizarán **dentro del archivo Power BI**. No se necesita un pipeline externo de Python ni una base PostgreSQL para este flujo.

## Dataset

- **Fuente:** CSV público de tráfico aéreo comercial origen–destino de Colombia.
- **Archivo:** disponible en la carpeta [`data/`](data/).
- **Dimensiones del archivo original:** 478.010 registros y 16 columnas.
- **Período:** enero de 2020 a junio de 2026 (2026 es parcial).
- **Medidas principales:** `Pasajeros` y `Carga_Correo (Kg)`.
- **Columnas de análisis:** año, mes, aerolínea, origen, destino, tráfico y tipo de vuelo.

Durante la revisión inicial se identificaron 52 valores faltantes de pasajeros y 70 apariciones duplicadas adicionales. Se revisará su tratamiento en Power Query antes de modificar registros; un dato faltante no equivale automáticamente a cero.

## Preguntas de negocio

1. ¿Cómo evoluciona el número de pasajeros a lo largo del tiempo?
2. ¿Cuáles son las rutas origen–destino con más pasajeros?
3. ¿Qué aerolíneas concentran la mayor participación de pasajeros?
4. ¿Qué variaciones de demanda se observan entre meses?
5. ¿Qué rutas y aerolíneas transportan más carga y correo?

## Indicadores propuestos

| Indicador | Qué muestra |
| --- | --- |
| Total de pasajeros | Suma de pasajeros registrados |
| Total de carga | Suma de carga y correo en kg |
| Pasajeros por ruta | Comparación de rutas dirigidas origen → destino |
| Participación por aerolínea | Proporción de pasajeros por empresa |
| Evolución temporal | Pasajeros por año y mes |

Las medidas y el modelo relacional ya se implementaron dentro de Power BI. Véanse los [resultados y conclusiones](docs/04_resultados_y_conclusiones.md).

## Estructura del repositorio

```text
colombia-air-traffic-analysis/
├── assets/          # Portada
├── data/            # CSV original
├── dashboard/       # Archivo .pbix final (pendiente)
├── docs/            # Guía, metodología, resultados y conclusiones
├── presentation/    # Presentación final (pendiente)
├── README.md
└── .gitignore
```

**Nota:** `dashboard/` y `presentation/` son carpetas previstas para la entrega; aparecerán en GitHub una vez que se agreguen los archivos correspondientes. El repositorio puede conservar archivos auxiliares de configuración que no forman parte del entregable.

## Cómo reproducir el proyecto

1. Abrir **Power BI Desktop**.
2. Ir a **Obtener datos → Texto/CSV** y elegir el archivo de `data/`.
3. Abrir **Transformar datos** para aplicar los pasos de limpieza en Power Query.
4. Crear las relaciones en la **vista Modelo**.
5. Definir las medidas DAX y construir las visualizaciones.
6. Guardar el reporte `.pbix` en `dashboard/` y la presentación en `presentation/`.

## Estado actual

- [x] Definición del problema y preguntas de negocio.
- [x] Repositorio y dataset inicial.
- [x] Limpieza y transformaciones en Power Query.
- [x] Modelo relacional en Power BI.
- [x] Medidas DAX y dashboard.
- [x] Documentación de hallazgos y conclusiones.
- [ ] Presentación final.

## Limitaciones

- No comparar el total de 2026 (año parcial) directamente con el de años completos.
- Diferenciar los valores nulos de pasajeros de los ceros registrados.
- Distinguir rutas de ida y de regreso; el origen y el destino importan.
- El dataset describe pasajeros y carga, no rentabilidad ni puntualidad.

## Documentación y créditos

- [Alcance y objetivos](docs/01_alcance_y_objetivos.md): problema, preguntas, límites y entregables.
- [Fuente y diccionario de datos](docs/02_fuente_y_diccionario.md): 16 columnas, tipos esperados y precauciones.
- [Metodología de Power BI](docs/03_metodologia_power_bi.md): proceso y criterios de cierre.
- [Resultados, hallazgos y conclusiones](docs/04_resultados_y_conclusiones.md): resultados observados, interpretaciones y límites del análisis.
- Guía: [Proyecto Final — EstudIA Nivel Básico](docs/Proyecto_Final_Nivel_Basico_EstudIA.docx).
- Contexto académico: EstudIA — Alcaldía de Medellín, Nodo EAFIT y Corporación Gilberto Echeverri Mejía.
- Datos: conjunto público de transporte aéreo comercial origen–destino de Colombia.

> El enfoque de entrega en Power BI sigue la indicación reciente de clase. Si el docente mantiene requisitos adicionales de la guía original (por ejemplo, SQL), deberán verificarse por separado.
