# -----------------------------------------------------
# validacion_supuestos.R
# Ejemplo: Validacion de supuestos con residuales
# estandarizados, estudentizados y pruebas formales
# -----------------------------------------------------

# install.packages(c("lmtest", "car"))  # si no estan instalados
library(lmtest)
library(car)

set.seed(10)

# Simular datos
n <- 50
X1 <- rnorm(n, 40, 8)
X2 <- rnorm(n, 20, 5)
Y  <- 10 + 1.5 * X1 - 0.8 * X2 + rnorm(n, 0, 5)

datos <- data.frame(Y, X1, X2)
modelo <- lm(Y ~ X1 + X2, data = datos)

# --- Residuales crudos ---
residuales <- residuals(modelo)

# --- Residuales estandarizados (d_i) ---
MSE <- sum(residuales^2) / modelo$df.residual
d_i <- residuales / sqrt(MSE)

# --- Residuales estudentizados (r_i) ---
r_i <- rstandard(modelo)   # R ya calcula esto internamente

# Observaciones atipicas potenciales (|r_i| > 3)
which(abs(r_i) > 3)

# --- Grafico de probabilidad normal de residuales ---
qqnorm(r_i)
qqline(r_i, col = "red")

# --- Prueba de normalidad: Shapiro-Wilk ---
shapiro.test(residuales)

# --- Grafico de residuales vs valores ajustados (varianza constante) ---
plot(fitted(modelo), r_i,
     main = "Residuales estudentizados vs Ajustados",
     xlab = "Valores ajustados", ylab = "Residuales estudentizados")
abline(h = 0, col = "red")

# --- Prueba de Goldfeld-Quandt (homocedasticidad) ---
gqtest(modelo)

# --- Prueba de Durbin-Watson (independencia) ---
dwtest(modelo)