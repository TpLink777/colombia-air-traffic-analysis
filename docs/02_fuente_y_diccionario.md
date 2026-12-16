# Fuente de datos y diccionario inicial

**Estado:** descripción del archivo fuente; tipos finales y transformaciones por validar en Power Query.  
**Fuente de trabajo:** archivo CSV público de tráfico aéreo comercial origen–destino, guardado en [`data/`](../data/).

## 1. Descripción general

| Característica | Valor de referencia |
| --- | --- |
| Registros originales | 478.010 |
| Columnas | 16 |
| Período | Enero de 2020 a junio de 2026 |
| Cobertura de 2026 | Parcial |
| Variables cuantitativas | Pasajeros; carga y correo (kg) |
| Variables de agrupación | Año/mes, aerolínea, origen/destino y clasificación |

Estos valores son antecedentes de la exploración inicial; se confirmarán al importar el CSV a Power BI.

## 2. Diccionario de las 16 columnas

Los **tipos propuestos** sirven como guía de modelado; no significan que ya se hayan convertido.

| Columna original | Descripción de trabajo | Tipo propuesto |
| --- | --- | --- |
| `Sigla Empresa` | Código identificador de aerolínea | Texto |
| `Nombre` | Nombre de la aerolínea | Texto |
| `Año` | Año del registro; puede aparecer como `2,020` | Entero |
| `Número de Mes` | Número del mes (1–12) | Entero |
| `Origen` | Código del aeropuerto de origen | Texto |
| `Nombre Origen` | Nombre del aeropuerto de origen | Texto |
| `Ciudad Origen` | Ciudad asociada al origen | Texto |
| `Pais Origen` | País asociado al origen | Texto |
| `Destino` | Código del aeropuerto de destino | Texto |
| `Nombre Destino` | Nombre del aeropuerto de destino | Texto |
| `Ciudad Destino` | Ciudad asociada al destino | Texto |
| `Pais Destino` | País asociado al destino | Texto |
| `Tráfico (N/I)` | Categoría codificada de tráfico | Texto |
| `Tipo Vuelo` | Categoría codificada de vuelo | Texto |
| `Pasajeros` | Número de pasajeros registrados | Número entero, admite nulos |
| `Carga_Correo (Kg)` | Cantidad de carga y correo transportados | Número, en kg |

**Precaución:** en `Tráfico (N/I)` se han observado `N`, `I` y `E`; en `Tipo Vuelo`, `T`, `C`, `R` y `A`. No asignar significados ni eliminar categorías sin verificar la documentación de origen.

## 3. Calidad de datos: antecedentes

En el análisis exploratorio previo se identificaron:

- **52 valores faltantes** en `Pasajeros`.
- **70 filas repetidas adicionales**, equivalentes a 70 combinaciones exactas que aparecían dos veces.
- Los duplicados exactos observados se concentraban en 2020 y 2021.
- `Año` se presenta en un formato que requiere atención al convertirlo a número.

Estos son **hallazgos preliminares sobre el archivo original**, no decisiones de eliminación ni resultados del dashboard.

## 4. Precauciones al transformar

- Preservar una copia sin modificaciones del CSV.
- Asegurar que el año se convierta correctamente a entero, sin confundir `2,020` con un decimal.
- Comprobar la conversión numérica de `Pasajeros` y `Carga_Correo (Kg)` con la configuración regional adecuada.
- Mantener `null` diferente de `0` en pasajeros, salvo criterio de negocio justificado.
- No quitar duplicados exactos de la tabla principal sin decidir previamente si reflejan errores de consolidación.
- Verificar que los códigos de origen y destino sigan siendo textos y que las rutas inversas sean distintas.

## 5. Nivel de detalle y límites

Cada fila contiene dimensiones de tiempo, aerolínea, ruta y clasificación junto con métricas. **El nivel de detalle oficial de cada registro debe verificarse** antes de interpretarlo como «un vuelo individual»; el CSV no ofrece aquí un identificador único de vuelo.

El conjunto no informa directamente ingresos, costes, capacidad de asientos, retrasos ni motivos de cambio de demanda.

## 6. Próxima validación en Power BI

Al iniciar Power Query: revisar el número de filas y columnas, confirmar tipos, inspeccionar errores de conversión y dejar registradas únicamente las decisiones que efectivamente se apliquen.

**La documentación de resultados e interpretación de gráficos se elaborará al terminar el dashboard**, no en este archivo.
