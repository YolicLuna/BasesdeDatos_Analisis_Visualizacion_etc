# Análisis de visitantes a zonas arqueológicas de México

Proyecto de análisis exploratorio de datos (EDA) sobre los visitantes de zonas arqueológicas de México entre 1996 y 2026. El objetivo es estudiar la evolución de las visitas, la estacionalidad, la procedencia nacional o extranjera y la concentración de visitantes en los principales recintos.

---

## Objetivo

Analizar los datos de visitantes para identificar:

* La tendencia histórica de las visitas a zonas arqueológicas.
* La diferencia entre visitantes nacionales y extranjeros.
* Los meses con mayor afluencia.
* Los recintos y estados con mayor concentración de visitantes.
* Los cambios en la recuperación de visitas después de 2020.

---

## Fuente de datos

* Datos abiertos de **Visitantes a zonas arqueológicas**, publicados en el portal de Datos Abiertos de México:
  [https://www.datos.gob.mx/dataset/visitantes_zonas_arqueologicas](https://www.datos.gob.mx/dataset/visitantes_zonas_arqueologicas).
* Información mensual por recinto, desde 1996 hasta 2026.
* El CSV **sí está incluido en este repositorio**, en `inah_visitantes_zonas_general.csv`.
* Fecha de consulta y descarga de los datos para este análisis: 14 de diciembre de 2026.

Cada registro contiene el año, estado, clave SIINAH, nombre del recinto y el número de visitantes nacionales y extranjeros por mes.

---

## Tecnologías utilizadas

* Python.
* Pandas.
* Matplotlib.
* Jupyter Notebook.

---

## Análisis realizado

* Carga y revisión inicial del conjunto de datos.
* Revisión de tipos de datos, valores nulos y duplicados.
* Análisis de la cobertura anual y de los recintos registrados.
* Revisión y corrección de nombres inconsistentes de recintos.
* Creación de totales mensuales y anuales por tipo de visitante.
* Análisis de tendencias de visitantes por año.
* Análisis de estacionalidad mensual.
* Comparación entre visitantes nacionales y extranjeros.
* Identificación de los recintos y estados con mayor afluencia.
* Comparación de la recuperación de visitas en 2025 respecto a 2019.

Decisiones de limpieza:

* Se unificaron las variantes de **Teotihuacan** que diferían por el uso de mayúscula, conservando una sola escritura.
* Se unificó **Cerro de las Ventanas** con **Las Ventanas** bajo el nombre más reciente. Esta correspondencia es una suposición razonable basada en el registro, pero no está confirmada por una fuente externa.

---

## Visualizaciones

El análisis incluye:

* Gráfica de línea con la evolución anual de visitantes.
* Gráfica de barras horizontales con los recintos más visitados.
* Gráfica mensual de visitantes nacionales y extranjeros.

---

## Insights

* **Cobertura histórica:** el número de recintos registrados varía entre aproximadamente 143 y 180. Parte del crecimiento observado en las visitas puede deberse a cambios en la cobertura del registro.
* **Tendencia:** las visitas permanecieron relativamente estables hasta 2012, crecieron hasta 2017-2018 y tuvieron un descenso importante en 2020.
* **Impacto de 2020:** la afluencia descendió cerca del 70 por ciento y ha mostrado una recuperación parcial desde entonces.
* **Estacionalidad:** calculada con los datos completos de 2022-2025, muestra que los visitantes nacionales concentran mayor afluencia en marzo-abril, julio-agosto y diciembre; los extranjeros visitan más entre noviembre y febrero.
* **Peso de los extranjeros:** la proporción de visitantes extranjeros aumentó de aproximadamente 28-30 por ciento a 34-39 por ciento en los últimos años.
* **Concentración:** sobre las visitas acumuladas de 1996-2026, Teotihuacan, Chichén Itzá y Tulum concentran el 48.3 por ciento; los diez recintos más visitados representan el 71.3 por ciento. Esta medida favorece a los recintos con más años registrados.
* **Estados destacados:** Yucatán, Estado de México y Quintana Roo encabezaron las visitas durante 2022-2025.
* **Recuperación desigual:** entre los cinco recintos más visitados comparados, en 2025 Chichén Itzá alcanzó el 92.2 por ciento de sus visitas de 2019, mientras que Palenque llegó al 38.9 por ciento.

---

## Conceptos aplicados

* Análisis exploratorio de datos (EDA).
* Limpieza y preparación de datos.
* Análisis de valores nulos y datos duplicados.
* Estadística descriptiva.
* Análisis de tendencias.
* Análisis estacional.
* Comparación de grupos.
* Visualización de datos.

---

## Cómo ejecutar

1. Instalar las dependencias:

```bash
pip install pandas matplotlib jupyter
```

2. Ejecutar Jupyter Notebook:

```bash
jupyter notebook
```

3. Abrir:

```text
eda.ipynb
```

El archivo `inah_visitantes_zonas_general.csv` ya está dentro de la misma carpeta del proyecto, por lo que el análisis puede ejecutarse sin una descarga adicional.

---

## Enfoque del proyecto

Este proyecto se enfoca en describir patrones de visita a zonas arqueológicas mediante análisis histórico y comparación entre recintos. Los resultados permiten observar tendencias y concentraciones, aunque no prueban las causas de los cambios.

## Limitaciones

* Los datos de 2026 están incompletos y solo contienen enero a septiembre.
* Los ceros pueden representar ausencia de datos o ausencia real de visitantes.
* Los cambios de nombre de algunos recintos pueden generar incertidumbres en la agrupación histórica.
* El conjunto de datos describe patrones de afluencia, pero no contiene información suficiente para explicar causalmente cambios como los ocurridos durante la pandemia.

---

## Nota de aprendizaje

Desarrollado como ejercicio de aprendizaje y practica, con apoyo de la IA Claude como guía y apoyo para obtener fuentes confiables y aprender más sobre los temas abordados.
