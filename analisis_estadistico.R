# ==============================================================================
# Actividad Final: Sistematización y Métodos Estadísticos
# Análisis de actividad física, calidad del sueño y marcadores metabólicos
# ==============================================================================

# 1. Instalación y carga de paquetes necesarios
paquetes <- c("tidyverse", "readxl", "gtsummary", "broom", "car", "lmtest")
nuevos <- paquetes[!(paquetes %in% installed.packages()[, "Package"])]
if (length(nuevos)) install.packages(nuevos)

library(tidyverse)
library(readxl)
library(gtsummary)
library(broom)
library(car)
library(lmtest)

# 2. Importación y preparación de datos
datos <- read_excel("datos_salud_actividad_fisica.xlsx", sheet = "Datos") |>
  mutate(
    sexo = factor(sexo, levels = c("Femenino", "Masculino")),
    actividad_fisica = factor(actividad_fisica, levels = c("Baja", "Moderada", "Alta"), ordered = TRUE),
    calidad_sueno = factor(calidad_sueno, levels = c("Regular", "Buena"), ordered = TRUE)
  )

# Verificación de estructura y valores perdidos
str(datos)
colSums(is.na(datos))

# 3. Análisis Exploratorio de Datos (EDA)
summary(datos)

cat("\n--- Pruebas de normalidad globales (Shapiro-Wilk) ---\n")
print(shapiro.test(datos$edad_anios))
print(shapiro.test(datos$circunferencia_abdominal_cm))
print(shapiro.test(datos$glucosa_ayunas_mg_dl))

# 4. Pregunta A: Asociación entre actividad física y calidad del sueño
cat("\n--- PREGUNTA A: Chi-cuadrado de Pearson ---\n")
tabla_ab <- table(datos$actividad_fisica, datos$calidad_sueno)
print(tabla_ab)
print(round(prop.table(tabla_ab, margin = 1) * 100, 2))

test_chi2 <- chisq.test(tabla_ab, correct = FALSE)
print(test_chi2)
v_cramer <- sqrt(as.numeric(test_chi2$statistic) / (nrow(datos) * (min(dim(tabla_ab)) - 1)))
cat("V de Cramer:", round(v_cramer, 4), "\n")

# 5. Pregunta B: Diferencias de glucosa según actividad física
cat("\n--- PREGUNTA B: ANOVA de un factor ---\n")
datos |>
  group_by(actividad_fisica) |>
  summarise(
    n = n(),
    media = mean(glucosa_ayunas_mg_dl),
    de = sd(glucosa_ayunas_mg_dl),
    mediana = median(glucosa_ayunas_mg_dl),
    ric = IQR(glucosa_ayunas_mg_dl),
    p_shapiro = shapiro.test(glucosa_ayunas_mg_dl)$p.value
  ) |>
  print()

print(leveneTest(glucosa_ayunas_mg_dl ~ actividad_fisica, data = datos))

fit_anova <- aov(glucosa_ayunas_mg_dl ~ actividad_fisica, data = datos)
print(summary(fit_anova))
print(TukeyHSD(fit_anova))
print(kruskal.test(glucosa_ayunas_mg_dl ~ actividad_fisica, data = datos))

# 6. Pregunta C: Predicción de glucosa mediante circunferencia abdominal
cat("\n--- PREGUNTA C: Regresión Lineal Simple y Múltiple ---\n")
print(cor.test(datos$circunferencia_abdominal_cm, datos$glucosa_ayunas_mg_dl))

fit_rls <- lm(glucosa_ayunas_mg_dl ~ circunferencia_abdominal_cm, data = datos)
print(summary(fit_rls))
print(confint(fit_rls))

# Diagnóstico de supuestos del modelo lineal
print(shapiro.test(residuals(fit_rls)))
print(bptest(fit_rls))
print(durbinWatsonTest(fit_rls))

# Modelo ajustado multivariable
fit_rlm <- lm(
  glucosa_ayunas_mg_dl ~ circunferencia_abdominal_cm + actividad_fisica + edad_anios + sexo + calidad_sueno,
  data = datos
)
print(summary(fit_rlm))
print(vif(fit_rlm))
