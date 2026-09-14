# -----------------------------------------------------
# estimacion_mco_manual.R
# Ejemplo: Estimacion de beta_hat por MCO paso a paso
# comparando calculo manual vs. lm()
# -----------------------------------------------------

set.seed(7)

# Simular datos: variable respuesta y 2 predictoras
n <- 40
X1 <- rnorm(n, mean = 30, sd = 5)
X2 <- rnorm(n, mean = 15, sd = 3)
Y  <- 8 + 2.5 * X1 - 1.3 * X2 + rnorm(n, 0, 4)

# Construir matriz de diseno X (con columna de 1's para el intercepto)
X <- cbind(1, X1, X2)
colnames(X) <- c("Intercepto", "X1", "X2")
Y <- matrix(Y, ncol = 1)

# --- Paso 1: Calcular X'X y verificar que sea invertible ---
XtX <- t(X) %*% X
det(XtX)  # debe ser distinto de cero

# --- Paso 2: Resolver las ecuaciones normales: X'X beta = X'y ---
Xty <- t(X) %*% Y

# --- Paso 3: Estimador de MCO: beta_hat = (X'X)^-1 X'y ---
beta_hat <- solve(XtX) %*% Xty
print(beta_hat)

# --- Paso 4: Calcular los valores ajustados Y_hat = X %*% beta_hat ---
Y_hat <- X %*% beta_hat

# --- Paso 5: Calcular la suma de cuadrados del error S(beta) ---
residuales <- Y - Y_hat
SCE <- t(residuales) %*% residuales
print(SCE)

# --- Verificacion con la funcion lm() ---
datos <- data.frame(Y = as.vector(Y), X1, X2)
modelo <- lm(Y ~ X1 + X2, data = datos)
coef(modelo)
sum(residuals(modelo)^2)  # debe coincidir con SCE