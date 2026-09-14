# -----------------------------------------------------
# propiedades_estimadores_mco.R
# Ejemplo: Verificacion empirica de insesgadez y
# varianza del estimador beta_hat mediante simulacion
# -----------------------------------------------------

set.seed(2024)

# Parametros verdaderos (poblacionales)
beta0_real <- 5
beta1_real <- 2
beta2_real <- -1.5
sigma2_real <- 9  # varianza real de los errores

n <- 30           # tamano de muestra
n_sim <- 2000     # numero de simulaciones (muestras)

# Matriz de diseno fija (misma en todas las simulaciones)
set.seed(1)
X1 <- rnorm(n, 20, 4)
X2 <- rnorm(n, 10, 2)
X <- cbind(1, X1, X2)

# Matriz para guardar los beta_hat de cada simulacion
betas_sim <- matrix(NA, nrow = n_sim, ncol = 3)
colnames(betas_sim) <- c("Intercepto", "X1", "X2")

# --- Simulacion de Monte Carlo ---
set.seed(2024)
for (i in 1:n_sim) {
  errores <- rnorm(n, mean = 0, sd = sqrt(sigma2_real))
  Y <- beta0_real + beta1_real * X1 + beta2_real * X2 + errores
  
  beta_hat <- solve(t(X) %*% X) %*% t(X) %*% Y
  betas_sim[i, ] <- beta_hat
}

# --- Verificar insesgadez: promedio de beta_hat sobre las simulaciones ---
colMeans(betas_sim)
# Se espera que se aproxime a: c(5, 2, -1.5)

# --- Verificar varianza empirica vs. teorica: V(beta_hat) = sigma^2 (X'X)^-1 ---
var_empirica <- apply(betas_sim, 2, var)
print(var_empirica)

V_teorica <- sigma2_real * solve(t(X) %*% X)
print(diag(V_teorica))

# --- Comparacion con un ajuste real via lm() y su MSE ---
Y_ejemplo <- beta0_real + beta1_real * X1 + beta2_real * X2 + rnorm(n, 0, sqrt(sigma2_real))
datos <- data.frame(Y = Y_ejemplo, X1, X2)
modelo <- lm(Y ~ X1 + X2, data = datos)

MSE <- sum(residuals(modelo)^2) / modelo$df.residual
V_beta_estimada <- MSE * solve(t(X) %*% X)
print(sqrt(diag(V_beta_estimada)))  # errores estandar estimados
summary(modelo)$coefficients[, "Std. Error"]  # deben coincidir