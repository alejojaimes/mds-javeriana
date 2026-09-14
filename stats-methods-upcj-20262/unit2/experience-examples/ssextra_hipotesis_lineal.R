# -----------------------------------------------------
# ssextra_hipotesis_lineal.R
# Ejemplo: Prueba de un subconjunto de coeficientes
# via SSextra y prueba de hipotesis lineal general
# -----------------------------------------------------

set.seed(99)

# Simular datos con 5 predictoras
n <- 80
X1 <- rnorm(n, 20, 5)
X2 <- rnorm(n, 15, 4)
X3 <- rnorm(n, 30, 6)
X4 <- rnorm(n, 10, 3)
X5 <- rnorm(n, 25, 5)

# Y depende fuertemente de X3 y X4, poco de X1, X2, X5
Y <- 10 + 0.2*X1 - 0.1*X2 + 1.5*X3 + 1.2*X4 + 0.05*X5 + rnorm(n, 0, 8)

datos <- data.frame(Y, X1, X2, X3, X4, X5)

# --- Modelo completo (FM) ---
modelo_completo <- lm(Y ~ X1 + X2 + X3 + X4 + X5, data = datos)
summary(modelo_completo)

# --- Modelo reducido (RM): H0: beta1 = beta2 = beta5 = 0 ---
modelo_reducido <- lm(Y ~ X3 + X4, data = datos)

# --- Prueba F via anova() (usa SSextra automaticamente) ---
anova(modelo_reducido, modelo_completo)

# --- Calculo manual del estadistico F0 ---
SSE_RM <- sum(residuals(modelo_reducido)^2)
SSE_FM <- sum(residuals(modelo_completo)^2)
r  <- modelo_reducido$df.residual - modelo_completo$df.residual  # grados de libertad de la hipotesis
MSE_FM <- SSE_FM / modelo_completo$df.residual

SSH <- SSE_RM - SSE_FM
MSH <- SSH / r
F0  <- MSH / MSE_FM

cat("F0 calculado manualmente:", F0, "\n")
cat("Valor p:", pf(F0, r, modelo_completo$df.residual, lower.tail = FALSE), "\n")

# -----------------------------------------------------
# Prueba de hipotesis lineal general: H0: beta1 = beta2
# usando el paquete 'car' -> funcion linearHypothesis()
# -----------------------------------------------------
# install.packages("car")
library(car)

linearHypothesis(modelo_completo, "X1 = X2")

# Prueba conjunta de varias restricciones lineales:
# H0: X1 = 0, X2 = 0, X5 = 0  (equivalente al ejemplo SSextra anterior)
linearHypothesis(modelo_completo, c("X1 = 0", "X2 = 0", "X5 = 0"))