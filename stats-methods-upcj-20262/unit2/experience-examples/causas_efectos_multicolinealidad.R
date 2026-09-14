# -----------------------------------------------------
# causas_efectos_multicolinealidad.R
# Ejemplo: Ilustracion de la inflacion de varianza (c*jj)
# y el patron "F significativa, ningun t individual"
# -----------------------------------------------------

set.seed(88)

n <- 100

# Simular tres predictoras, dos de ellas altamente correlacionadas
X1 <- rnorm(n, 50, 10)
X2 <- 0.95 * X1 + rnorm(n, 0, 2)   # X2 altamente explicada por X1
X3 <- rnorm(n, 30, 8)              # independiente

Y <- 20 + 1.2 * X1 + 0.8 * X2 + 0.5 * X3 + rnorm(n, 0, 6)

datos <- data.frame(Y, X1, X2, X3)

# --- Modelo completo ---
modelo <- lm(Y ~ X1 + X2 + X3, data = datos)
summary(modelo)
# Se espera: F global significativa, pero X1 y/o X2 posiblemente no significativas

# -----------------------------------------------------
# Calculo manual de c*jj = 1/(1 - R2_j) para cada predictora
# -----------------------------------------------------

# R2 de X1 explicada por las demas predictoras (X2, X3)
R2_X1 <- summary(lm(X1 ~ X2 + X3, data = datos))$r.squared
c_X1 <- 1 / (1 - R2_X1)

# R2 de X2 explicada por las demas predictoras (X1, X3)
R2_X2 <- summary(lm(X2 ~ X1 + X3, data = datos))$r.squared
c_X2 <- 1 / (1 - R2_X2)

# R2 de X3 explicada por las demas predictoras (X1, X2)
R2_X3 <- summary(lm(X3 ~ X1 + X2, data = datos))$r.squared
c_X3 <- 1 / (1 - R2_X3)

cat("c*jj para X1:", c_X1, "\n")
cat("c*jj para X2:", c_X2, "\n")
cat("c*jj para X3:", c_X3, "\n")
# X1 y X2 deben mostrar valores altos (inflacion), X3 cercano a 1

# --- Verificacion con VIF del paquete car (equivalente a c*jj) ---
library(car)
vif(modelo)

# -----------------------------------------------------
# Traza de (X'X)^-1 y valores propios de X'X
# -----------------------------------------------------
X <- cbind(1, X1, X2, X3)
XtX <- t(X) %*% X

valores_propios <- eigen(XtX)$values
print(valores_propios)  # el mas pequeno indica cercania a singularidad

traza <- sum(diag(solve(XtX)))
cat("Traza de (X'X)^-1:", traza, "\n")