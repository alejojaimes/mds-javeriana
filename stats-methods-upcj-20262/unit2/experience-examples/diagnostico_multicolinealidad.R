# -----------------------------------------------------
# diagnostico_multicolinealidad.R
# Ejemplo: Diagnostico completo de multicolinealidad
# (correlaciones, VIF, numero e indice de condicion,
# proporciones de descomposicion de varianza)
# -----------------------------------------------------

# install.packages(c("car", "mctest"))  # si no estan instalados
library(car)
library(mctest)

set.seed(88)

n <- 100
X1 <- rnorm(n, 50, 10)
X2 <- 0.95 * X1 + rnorm(n, 0, 2)   # altamente correlacionada con X1
X3 <- rnorm(n, 30, 8)              # independiente

Y <- 20 + 1.2 * X1 + 0.8 * X2 + 0.5 * X3 + rnorm(n, 0, 6)

datos <- data.frame(Y, X1, X2, X3)
modelo <- lm(Y ~ X1 + X2 + X3, data = datos)
summary(modelo)

# --- 1. Matriz de correlaciones entre predictoras ---
cor(datos[, c("X1", "X2", "X3")])

# --- 2. Factores de Inflacion de Varianza (VIF) ---
vif(modelo)

# --- 3. Numero de condicion e indice de condicion ---
X <- model.matrix(modelo)[, -1]  # excluye el intercepto
X_centrado <- scale(X, center = TRUE, scale = FALSE)  # datos centrados

XtX <- t(X_centrado) %*% X_centrado
valores_propios <- eigen(XtX)$values
print(valores_propios)

# Numero de condicion (kappa) - usando el valor propio max y min
kappa_val <- sqrt(max(valores_propios) / min(valores_propios))
cat("Numero de condicion (sqrt kappa):", kappa_val, "\n")

# Indice de condicion para cada valor propio
indices_condicion <- sqrt(max(valores_propios) / valores_propios)
print(indices_condicion)

# --- 4. Proporciones de descomposicion de varianza ---
# Usando el paquete mctest para el diagnostico completo
mctest::eigprop(modelo)