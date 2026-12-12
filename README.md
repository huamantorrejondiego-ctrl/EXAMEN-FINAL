# Análisis Estadístico: Actividad Física, Calidad del Sueño y Glucosa en Ayunas

Proyecto reproducible desarrollado para la **Actividad Final** del curso **Sistematización y Métodos Estadísticos**.

## Descripción del Proyecto
Este repositorio contiene el flujo completo de análisis estadístico aplicado a la base de datos `datos_salud_actividad_fisica.xlsx` ($N = 90$ participantes), abordando tres preguntas de investigación mediante estadística descriptiva, pruebas de hipótesis paramétricas y no paramétricas, y modelamiento de regresión lineal.

### Preguntas de Investigación
1. **Asociación categórica:** ¿Existe asociación entre el nivel de actividad física y la calidad del sueño? *(Prueba Chi-cuadrado de Pearson y V de Cramér)*.
2. **Comparación de grupos:** ¿Existen diferencias en los niveles de glucosa según el nivel de actividad física? *(ANOVA de un factor, prueba de Levene y post-hoc Tukey HSD)*.
3. **Modelamiento predictivo:** ¿La circunferencia abdominal permite predecir los niveles de glucosa en ayunas? *(Correlación de Pearson, Regresión Lineal Simple y Regresión Lineal Múltiple ajustada)*.

## Estructura del Repositorio
- `datos_salud_actividad_fisica.xlsx`: Base de datos original y diccionario de variables.
- `analisis_estadistico.qmd`: Documento reproducible en Quarto con código en R, tablas y gráficos.
- `analisis_estadistico.R`: Script independiente en R para ejecutar todo el flujo estadístico en consola.
- `Informe_Final_Estadistica.pdf`: Informe final compilado con resultados, tablas, gráficos e interpretación estadística y biológica.
- `README.md`: Documentación del repositorio e instrucciones de reproducción.

## Instrucciones para Reproducir el Análisis
1. Clonar o descargar este repositorio en su equipo local.
2. Abrir RStudio y establecer el directorio de trabajo en la carpeta raíz del proyecto.
3. Instalar los paquetes requeridos ejecutando en la consola de R:
   ```r
   install.packages(c("tidyverse", "readxl", "gtsummary", "broom", "car", "lmtest", "quarto"))
   ```
4. Ejecutar el script `analisis_estadistico.R` o renderizar el documento Quarto:
   ```bash
   quarto render analisis_estadistico.qmd
   ```
