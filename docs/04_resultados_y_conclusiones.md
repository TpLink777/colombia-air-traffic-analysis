# Resultados, hallazgos y conclusiones

**Proyecto:** Tráfico Aéreo Comercial en Colombia  
**Programa:** EstudIA — Nivel Básico  
**Herramientas:** Power BI Desktop, Power Query y DAX  
**Fecha de documentación:** 16 de diciembre de 2026  
**Período de los datos:** enero de 2020 a junio de 2026  

> **Alcance de la evidencia:** los resultados siguientes fueron comunicados por el autor tras observar su dashboard de Power BI. No se ha inspeccionado directamente el archivo `.pbix` para auditar las cifras. Por tanto, se distinguen las observaciones confirmadas en la conversación de las interpretaciones y de los valores aún no aportados.

## 1. Propósito del análisis

Explorar cómo se distribuyen y evolucionan los pasajeros y la carga/correo del tráfico aéreo comercial en Colombia, según año, mes, ruta dirigida, aerolínea y clasificación del vuelo.

Preguntas de trabajo:
1. ¿Cómo evoluciona el tráfico de pasajeros?
2. ¿Cuáles son las rutas dirigidas con más pasajeros?
3. ¿Qué aerolíneas concentran más pasajeros?
4. ¿Qué meses presentan mayor promedio de pasajeros?
5. ¿Qué aerolíneas transportan más carga y correo?

## 2. Fuente, preparación y calidad de los datos

El archivo fuente contiene **478.010 filas** y **16 columnas**, con información de **2020 a junio de 2026**. La unidad observacional se considera un **registro agregado de tráfico** según las variables del archivo; no se supone que cada fila sea un vuelo individual.

Transformaciones y decisiones aplicadas en Power Query:
- Se corrigió la interpretación del año, que aparecía con formato `2,020` y era leído inicialmente como decimal `2,02`, hasta obtener el entero `2020`.
- Se revisaron los tipos numéricos de `Número de Mes`, `Pasajeros` y `Carga_Correo (Kg)`.
- Se recortaron espacios externos en `Sigla Empresa`, `Origen` y `Destino`.
- Se conservaron los valores `null` de pasajeros, diferenciándolos del valor numérico cero.
- No se eliminaron automáticamente los registros donde pasajeros y carga son cero, ni las filas idénticas de la tabla de hechos.
- Según la validación realizada en Power Query, las cinco claves foráneas mostraron **0 % de errores y 0 % de vacíos** en el perfil sobre el conjunto completo.

Antecedentes de exploración del CSV original: **52 valores faltantes** en `Pasajeros` y **70 repeticiones exactas adicionales**. El usuario también observó numerosos registros con pasajeros y carga en cero; no se cuantificó este subconjunto ni se demostró que sea inválido. El porcentaje de vacíos observado en la vista previa de Power Query (1 %) no debe presentarse como porcentaje del conjunto completo sin una comprobación adicional.

## 3. Modelo de datos y medidas

Se reprodujo en Power BI el DER previamente elaborado en Lucidchart:

| Tabla | Contenido |
| --- | --- |
| `Fact_Trafico_Aereo` | `trafico_id`, cinco claves foráneas, `pasajeros`, `carga_correo_kg` |
| `Dim_Aerolinea` | `aerolinea_id`, `Sigla Empresa`, `Nombre` |
| `Dim_Aeropuerto` | `aeropuerto_id`, `codigo`, `nombre`, `ciudad`, `pais` |
| `Dim_Tiempo` | `tiempo_id`, `anio`, `mes` |
| `Dim_Clasificacion_Vuelo` | `clasificacion_id`, `trafico_ni`, `tipo_vuelo` |

La dimensión de aeropuertos participa dos veces, como origen y destino. La relación de **origen** quedó activa; la de **destino**, inactiva. Para mostrar la ruta dirigida se creó una columna calculada `Ruta` que obtiene ambos códigos, de modo que `MDE → BOG` y `BOG → MDE` no se confunden.

Las medidas principales construidas incluyen:
```dax
Total Pasajeros = SUM(Fact_Trafico_Aereo[pasajeros])

Total Carga (Kg) = SUM(Fact_Trafico_Aereo[carga_correo_kg])

Participación Aerolínea (%) =
DIVIDE(
    [Total Pasajeros],
    CALCULATE([Total Pasajeros], REMOVEFILTERS(Dim_Aerolinea)),
    0
)

Promedio Mensual Pasajeros =
AVERAGEX(
    VALUES(Dim_Tiempo[anio]),
    [Total Pasajeros]
)
```

El dashboard cuenta con indicadores de pasajeros y carga, evolución anual, Top 10 de rutas dirigidas, pasajeros por aerolínea, promedio de pasajeros por mes, carga por aerolínea, y segmentaciones funcionales por año y tipo de vuelo.

## 4. Resultados observados

Los resultados corresponden a la vista general del dashboard comunicada por el autor, con la salvedad de que las tarjetas pueden cambiar si se aplican filtros.

| Pregunta / indicador | Resultado observado | Precisión disponible |
| --- | --- | --- |
| Total de pasajeros | **Aproximadamente 308 millones** | Cifra redondeada mostrada en la tarjeta; no se comunicó el valor exacto |
| Total de carga y correo | KPI implementado | No se comunicó la cantidad numérica |
| Año con menos pasajeros | **2020** | Confirmado por comparación del gráfico con 2021 |
| Año con más pasajeros | **2025** | Observación del gráfico |
| Ruta dirigida con más pasajeros | **MDE → BOG** | Primera del Top 10 |
| Aerolínea con mayor total de pasajeros | **Avianca** | Primera en el gráfico |
| Mes con mayor promedio de pasajeros | **Diciembre (12)** | Primer lugar en gráfico de promedio mensual |
| Aerolínea con mayor carga y correo | **TAMPA CARGO S.A.S.** | Primera en el gráfico de carga |

**Alcance temporal:** 2026 comprende únicamente enero–junio. Los rankings se refieren a los registros del dataset y no deben extrapolarse a períodos posteriores ni a toda la actividad aérea nacional sin evaluar cobertura y definiciones.

## 5. Interpretación de los hallazgos

### 5.1 Evolución de pasajeros

**Observación:** 2020 fue el año con menos pasajeros y 2025 el de mayor total dentro de la comparación visual realizada.  
**Interpretación prudente:** existe una diferencia considerable entre el inicio y el final del período anual completo observado, compatible con una recuperación del tráfico aéreo. **No se ha establecido que cada año haya crecido respecto al anterior**, ni se ha cuantificado la variación interanual.

### 5.2 Rutas con más pasajeros

**Observación:** la ruta dirigida **MDE → BOG** encabezó el Top 10 por total acumulado de pasajeros.  
**Interpretación:** esta conexión destaca por su volumen dentro del conjunto de datos. La dirección importa: no equivale automáticamente a la ruta inversa ni a la suma de ambos trayectos.

### 5.3 Participación por aerolínea

**Observación:** **Avianca** lideró el acumulado de pasajeros.  
**Interpretación:** es la empresa con mayor volumen observado en esta fuente y período. No se obtuvo un porcentaje exacto de participación para documentarlo aquí.

### 5.4 Estacionalidad

**Observación:** **diciembre** obtuvo el mayor valor en la visualización `Promedio Mensual Pasajeros`.  
**Interpretación:** el patrón es compatible con una mayor demanda al cierre del año; las vacaciones o festividades son **hipótesis posibles, no causas probadas por el dataset**. La medida promedia años disponibles por mes, pero no controla las diferencias de cobertura dentro de cada período ni otros cambios entre años. Debe entenderse como una descripción exploratoria.

### 5.5 Carga y correo

**Observación:** **TAMPA CARGO S.A.S.** ocupó el primer lugar del gráfico de carga y correo por aerolínea.  
**Interpretación:** el liderazgo en carga no coincide necesariamente con el liderazgo en pasajeros, lo que muestra comportamientos diferentes entre las dos métricas. No se documenta un volumen exacto de kilogramos porque no fue proporcionado.

## 6. Conclusiones

1. **Power BI permitió convertir un CSV extenso en información consultable.** Las consultas de Power Query, el modelo relacional y las medidas DAX facilitan analizar pasajeros y carga por período, aerolínea y ruta.
2. **El tráfico de pasajeros muestra contrastes marcados entre años.** En los resultados revisados, 2020 presenta el menor total y 2025 el mayor, sin atribuir causas que la fuente no demuestra.
3. **Las rutas y las aerolíneas tienen concentraciones diferentes.** MDE → BOG lidera las rutas dirigidas por pasajeros, Avianca lidera pasajeros por empresa y TAMPA CARGO S.A.S. encabeza carga y correo.
4. **Diciembre destaca en el promedio mensual presentado.** El resultado aporta una pista sobre estacionalidad, pero requiere cautela por las diferencias de cobertura entre años y porque no se analizaron causas.
5. **La calidad y el contexto de los datos son esenciales.** No se igualaron `null` y cero, se conservaron los registros potencialmente dudosos hasta contar con un criterio, y se reconoce que 2026 es parcial.

## 7. Limitaciones y recomendaciones

- Los resultados reflejan el archivo utilizado; no verifican por sí solos la totalidad del mercado aéreo colombiano.
- El total de pasajeros es aproximado y no se dispone en esta documentación del valor exacto de carga/correo.
- La fuente tiene registros nulos, duplicados exactos y combinaciones con pasajeros y carga en cero que requieren una eventual auditoría de calidad, **sin considerarlos automáticamente errores**.
- Las claves numéricas generadas permiten organizar el modelo, pero los códigos y descripciones de aeropuertos/aerolíneas podrían presentar variantes; se recomienda una revisión adicional de consistencia del catálogo si el proyecto se amplía.
- Como una de las dos relaciones con `Dim_Aeropuerto` está inactiva, ciertos análisis por destino requieren medidas DAX específicas o un tratamiento consciente de las relaciones.
- Comparar 2026 con años completos puede inducir conclusiones equivocadas; se recomienda limitar comparaciones a meses equivalentes.
- No se pueden establecer relaciones causales, rentabilidad, puntualidad ni número de vuelos individuales con la información disponible.
- Se recomienda anexar una captura del dashboard y otra del modelo de Power BI a la presentación final.

## 8. Evidencias para la entrega

- Archivo de Power BI `.pbix` guardado por el autor (pendiente de incorporar al repositorio).
- DER de Lucidchart: [Estud-IA | Transporte Aéreo Comercial Colombia | DER](https://lucid.app/lucidchart/471b6b1d-a242-4591-bbe9-a840cdb98441/edit).
- CSV original en `data/`.
- Gráficos, medidas y filtros desarrollados en el dashboard.
- Presentación final pendiente de elaboración.

**Documentos relacionados:** [alcance y objetivos](01_alcance_y_objetivos.md) · [fuente y diccionario](02_fuente_y_diccionario.md) · [metodología](03_metodologia_power_bi.md).
