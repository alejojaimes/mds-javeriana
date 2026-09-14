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