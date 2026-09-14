# -----------------------------------------------------
# algebra_lineal_mco.R
# Ejemplo: Operaciones de algebra lineal aplicadas a MCO
# -----------------------------------------------------

# Definicion de una matriz de diseno X (intercepto + 2 predictoras)
X <- matrix(c(1, 2, 5,
              1, 3, 4,
              1, 4, 6,
              1, 5, 5,
              1, 6, 7), ncol = 3, byrow = TRUE)
colnames(X) <- c("Intercepto", "X1", "X2")

# Vector de respuesta Y
Y <- c(10, 12, 15, 17, 20)

# --- Operaciones basicas de algebra lineal ---

# Transpuesta de X
Xt <- t(X)

# Producto X'X
XtX <- t(X) %*% X
print(XtX)

# Determinante (verifica si es singular)
det(XtX)

# Matriz inversa de X'X (requiere determinante != 0)
XtX_inv <- solve(XtX)
print(XtX_inv)

# Estimacion de beta por MCO: beta_hat = (X'X)^-1 X'Y
beta_hat <- XtX_inv %*% t(X) %*% Y
print(beta_hat)

# Verificacion con la funcion lm()
datos <- data.frame(Y, X1 = X[,2], X2 = X[,3])
modelo <- lm(Y ~ X1 + X2, data = datos)
coef(modelo)

# --- Matriz sombrero (hat matrix), es idempotente y simetrica ---
H <- X %*% XtX_inv %*% t(X)

# Verificar idempotencia: H %*% H debe ser igual a H
all.equal(H %*% H, H)

# Verificar simetria: t(H) debe ser igual a H
all.equal(t(H), H)

# Forma cuadratica: Suma de Cuadrados de Residuales (SCE)
I <- diag(nrow(X))
SCE <- t(Y) %*% (I - H) %*% Y
print(SCE)