# -----------------------------------------------------
# inferencia_parametros.R
# Ejemplo: Pruebas de hipotesis e intervalos de confianza
# sobre los parametros del modelo, y comparacion de
# interpretaciones lin-lin, log-lin, lin-log, log-log
# -----------------------------------------------------

set.seed(55)

# Simular datos
n <- 60
X1 <- runif(n, 10, 100)     # ej. inversion en publicidad
X2 <- runif(n, 1, 50)       # ej. precio del producto
Y  <- 20 + 0.8 * X1 - 1.2 * X2 + rnorm(n, 0, 15)
Y  <- pmax(Y, 1)  # asegurar valores positivos para logaritmos

datos <- data.frame(Y, X1, X2)

# --- Modelo lin-lin ---
modelo_linlin <- lm(Y ~ X1 + X2, data = datos)
summary(modelo_linlin)

# --- Intervalos de confianza para los parametros (95%) ---
confint(modelo_linlin, level = 0.95)

# --- Prueba de hipotesis manual para beta_1 (H0: beta1 = 0) ---
coefs <- summary(modelo_linlin)$coefficients
beta1_hat <- coefs["X1", "Estimate"]
se_beta1  <- coefs["X1", "Std. Error"]
t_stat    <- beta1_hat / se_beta1
gl        <- modelo_linlin$df.residual
valor_p   <- 2 * pt(-abs(t_stat), df = gl)

cat("T calculado:", t_stat, "\n")
cat("Valor p:", valor_p, "\n")

# --- Prueba de hipotesis con valor especifico (H0: beta1 = 1) ---
B0 <- 1
t_stat_B0 <- (beta1_hat - B0) / se_beta1
valor_p_B0 <- 2 * pt(-abs(t_stat_B0), df = gl)
cat("T (H0: beta1 = 1):", t_stat_B0, " | Valor p:", valor_p_B0, "\n")

# --- Modelo log-lin: interpretacion porcentual de beta1 ---
modelo_loglin <- lm(log(Y) ~ X1 + X2, data = datos)
summary(modelo_loglin)
# beta1 * 100 = cambio porcentual en Y por unidad de X1

# --- Modelo lin-log: interpretacion por variacion de 1% en X1 ---
modelo_linlog <- lm(Y ~ log(X1) + X2, data = datos)
summary(modelo_linlog)
# beta1 / 100 = cambio en unidades de Y por 1% de cambio en X1

# --- Modelo log-log: interpretacion de elasticidad ---
modelo_loglog <- lm(log(Y) ~ log(X1) + log(X2), data = datos)
summary(modelo_loglog)
# beta1 = cambio porcentual en Y por 1% de cambio en X1 (elasticidad)