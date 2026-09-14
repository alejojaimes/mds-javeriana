# -----------------------------------------------------
# notacion_matricial_mrlm.R
# Ejemplo: Notacion matricial Y = X*beta + epsilon
# y matriz de varianzas-covarianzas
# -----------------------------------------------------

set.seed(42)

# Simular datos: 1 variable respuesta y 2 predictoras
n <- 8
X1 <- round(rnorm(n, 50, 10), 1)
X2 <- round(rnorm(n, 20, 5), 1)
Y  <- 5 + 1.2 * X1 + 0.8 * X2 + rnorm(n, 0, 3)

# Construir la matriz de diseno X (incluye columna de 1's para el intercepto)
X <- cbind(Intercepto = 1, X1 = X1, X2 = X2)
print(X)

# Vector Y
Y <- matrix(Y, ncol = 1)

# Estimacion matricial de beta: beta_hat = (X'X)^-1 X'Y
beta_hat <- solve(t(X) %*% X) %*% t(X) %*% Y
print(beta_hat)

# --- Matriz de varianzas-covarianzas de Y (ejemplo con 3 variables) ---
datos_multivar <- data.frame(
  y1 = rnorm(30, 10, 2),
  y2 = rnorm(30, 15, 3),
  y3 = rnorm(30, 8, 1.5)
)

# Matriz Sigma_y: varianzas en diagonal, covarianzas fuera
Sigma_y <- cov(datos_multivar)
print(round(Sigma_y, 3))

# Verificar que es simetrica
all.equal(Sigma_y, t(Sigma_y))

# --- Propiedad V[Ay] = A Sigma_y A' ---
A <- matrix(c(1, 0.5, -1,
              0, 1, 2), nrow = 2, byrow = TRUE)

V_Ay <- A %*% Sigma_y %*% t(A)
print(V_Ay)