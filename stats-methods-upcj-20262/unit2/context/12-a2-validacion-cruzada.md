# 12 · A2. Validación Cruzada

**Curso:** Modelos Estadísticos para la toma de decisiones
**Unidad:** 2 — Modelo de Regresión Lineal Múltiple
**Fuente original:** sección `A2` de `full_context.md`

---

## Descripción corta

Antes de utilizar los resultados de un modelo de regresión para tomar decisiones, es necesario validar su **sensibilidad y estabilidad** al ser expuesto a información distinta de la utilizada en su estimación original. La validación cruzada permite examinar si el modelo conserva su capacidad predictiva y la estructura de sus coeficientes cuando se ajusta con una submuestra distinta de los datos. El procedimiento consiste en: (1) estimar un primer modelo con todos los datos disponibles; (2) dividir la muestra en dos partes, una de **estimación** (entre 50% y 90% del total) y otra de **validación**; (3) reestimar el modelo usando únicamente la muestra de estimación y comparar sus coeficientes (magnitudes y signos) con el modelo original; (4) usar este modelo reestimado para predecir los valores de $\hat Y$ en la muestra de validación; y (5) correlacionar los valores observados $Y$ de la muestra de validación con sus respectivos $\hat Y$ estimados, obteniendo $r_{y,\hat y}$, el cual se compara con el $R^2$ del modelo original estimado con toda la muestra, para evaluar el **grado de encogimiento** (shrinkage) del poder predictivo. Opcionalmente, se puede realizar una **validación cruzada doble**, invirtiendo los roles de las muestras (la de validación pasa a ser de estimación y viceversa), para luego comparar ambos resultados y obtener una evaluación más robusta de la estabilidad del modelo.

## Modelamiento matemático

**Modelo estimado con toda la muestra (paso 1):**

\hat Y = X\hat\beta_{total}

**División de la muestra:**

n_{total} = n_{estimacion} + n_{validacion}

**Modelo reestimado solo con la muestra de estimación (paso 3):**

\hat Y = X\hat\beta_{estimacion}

**Predicción sobre la muestra de validación (paso 4):**

\hat Y_{validacion,i} = x_{validacion,i}\ \hat\beta_{estimacion}, \quad i=1,\dots,n_{validacion}

**Correlación entre valores observados y predichos en la muestra de validación (paso 5):**

r_{y,\hat y} = corr(Y_{validacion},\ \hat Y_{validacion})

**Comparación con el ajuste original:**

r_{y,\hat y}^2 \quad \text{vs.} \quad R^2_{total}

**Grado de encogimiento (shrinkage):**

\text{Encogimiento} = R^2_{total} - r_{y,\hat y}^2

## Explicación del modelamiento

- La lógica central es simple pero poderosa: un modelo que se ajusta muy bien a los datos con los que fue estimado, pero que **pierde poder predictivo** al aplicarse a datos nuevos, probablemente está **sobreajustado** (overfitting) a las particularidades de la muestra original.
- La comparación de **coeficientes** (paso 3) entre el modelo con toda la muestra y el modelo con solo la muestra de estimación evalúa si las relaciones estimadas (magnitud y signo de cada $\hat\beta_j$) son **consistentes** al cambiar la base de datos, o si son inestables y dependientes de las observaciones específicas usadas.
- La comparación entre $r_{y,\hat y}^2$ (poder predictivo en datos "nuevos") y $R^2_{total}$ (poder explicativo con todos los datos) cuantifica el **encogimiento**: cuanto mayor sea la diferencia, más evidencia hay de que el modelo original estaba capturando ruido específico de la muestra en lugar de una relación real y generalizable.
- La **validación cruzada doble** (intercambiar los roles de las dos muestras) permite obtener dos estimaciones independientes del grado de encogimiento, reduciendo la dependencia de una única partición arbitraria de los datos y dando una imagen más robusta de la estabilidad del modelo.
- Este procedimiento es conceptualmente el antecesor directo de técnicas más modernas como el **k-fold cross-validation**, donde en lugar de una sola partición se realizan múltiples particiones sistemáticas y se promedia el desempeño predictivo.

## En cortas palabras

La validación cruzada responde a la pregunta **"¿este modelo realmente sirve para predecir datos nuevos, o solo se ajusta bien a los datos con los que fue construido?"**, dividiendo los datos en una parte para estimar y otra para probar, y comparando qué tanto se mantiene el poder explicativo del modelo al pasar de una a otra.

## Casos de uso y aplicación

- **Selección de modelos:** comparar distintas especificaciones (con más o menos variables) según su estabilidad en validación cruzada, no solo su $R^2$ en la muestra completa.
- **Detección de sobreajuste:** identificar modelos que "memorizan" la muestra de entrenamiento pero generalizan mal.
- **Modelos predictivos en producción:** validar que un modelo de precios, demanda o riesgo mantenga su desempeño antes de desplegarlo con datos reales nuevos.
- **Estudios académicos y de investigación:** sustentar la robustez de los hallazgos de un modelo de regresión ante distintas particiones de los datos.
- **Comparación de algoritmos de Machine Learning:** aunque este procedimiento es clásico de la estadística, es la base conceptual de la validación cruzada usada en modelos de aprendizaje automático (train/test split, k-fold CV).

## Ejemplo

**Nombre script:** `validacion_cruzada.R`

```r
# -----------------------------------------------------
# validacion_cruzada.R
# Ejemplo: Validacion cruzada simple y doble para un
# modelo de regresion lineal multiple
# -----------------------------------------------------

set.seed(123)

# Simular datos
n <- 100
X1 <- rnorm(n, 40, 8)
X2 <- rnorm(n, 15, 4)
Y  <- 12 + 1.5 * X1 - 0.9 * X2 + rnorm(n, 0, 10)

datos <- data.frame(Y, X1, X2)

# --- Paso 1: Modelo con toda la muestra ---
modelo_total <- lm(Y ~ X1 + X2, data = datos)
R2_total <- summary(modelo_total)$r.squared
cat("R2 con toda la muestra:", R2_total, "\n")
coef(modelo_total)

# --- Paso 2: Dividir la muestra (70% estimacion, 30% validacion) ---
set.seed(123)
n_estimacion <- floor(0.7 * n)
indices_estimacion <- sample(1:n, n_estimacion)

muestra_estimacion <- datos[indices_estimacion, ]
muestra_validacion  <- datos[-indices_estimacion, ]

# --- Paso 3: Reestimar el modelo solo con la muestra de estimacion ---
modelo_estimacion <- lm(Y ~ X1 + X2, data = muestra_estimacion)
cat("\nCoeficientes modelo con toda la muestra:\n")
print(coef(modelo_total))
cat("\nCoeficientes modelo con muestra de estimacion:\n")
print(coef(modelo_estimacion))

# --- Paso 4: Predecir Y_hat para la muestra de validacion ---
Y_hat_validacion <- predict(modelo_estimacion, newdata = muestra_validacion)

# --- Paso 5: Correlacion entre Y observado y Y_hat en validacion ---
r_y_yhat <- cor(muestra_validacion$Y, Y_hat_validacion)
cat("\nCorrelacion r(y, y_hat) en validacion:", r_y_yhat, "\n")
cat("r^2 en validacion:", r_y_yhat^2, "\n")
cat("R2 original (toda la muestra):", R2_total, "\n")
cat("Encogimiento (shrinkage):", R2_total - r_y_yhat^2, "\n")

# -----------------------------------------------------
# Validacion cruzada DOBLE: invertir los roles de las muestras
# -----------------------------------------------------
modelo_estimacion2 <- lm(Y ~ X1 + X2, data = muestra_validacion)
Y_hat_validacion2  <- predict(modelo_estimacion2, newdata = muestra_estimacion)
r_y_yhat2 <- cor(muestra_estimacion$Y, Y_hat_validacion2)

cat("\n--- Validacion cruzada doble ---\n")
cat("r^2 (validacion 1):", r_y_yhat^2, "\n")
cat("r^2 (validacion 2, muestras invertidas):", r_y_yhat2^2, "\n")
```

**Interpretación esperada:** los coeficientes de `modelo_total` y `modelo_estimacion` deben ser similares en magnitud y signo, lo que sugiere estabilidad del modelo. El valor de `r_y_yhat^2` debe estar razonablemente cerca de `R2_total`; una diferencia grande (encogimiento alto) indicaría que el modelo original está sobreajustado. Al comparar los dos valores de $r^2$ en la validación cruzada doble, valores similares entre sí refuerzan la confianza en la estabilidad del modelo ante distintas particiones de los datos.

---
