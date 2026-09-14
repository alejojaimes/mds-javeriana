# -----------------------------------------------------
# alternativas_multicolinealidad.R
# Ejemplo: Comparacion de MCO, Ridge y Lasso ante
# la presencia de multicolinealidad
# -----------------------------------------------------

# install.packages("glmnet")  # si no esta instalado
library(glmnet)

set.seed(88)

n <- 100
X1 <- rnorm(n, 50, 10)
X2 <- 0.95 * X1 + rnorm(n, 0, 2)   # altamente correlacionada con X1
X3 <- rnorm(n, 30, 8)              # independiente

Y <- 20 + 1.2 * X1 + 0.8 * X2 + 0.5 * X3 + rnorm(n, 0, 6)

datos <- data.frame(Y, X1, X2, X3)

# --- Modelo MCO (referencia) ---
modelo_mco <- lm(Y ~ X1 + X2 + X3, data = datos)
coef(modelo_mco)

# --- Preparar matrices para glmnet ---
X_matriz <- as.matrix(datos[, c("X1", "X2", "X3")])
Y_vector <- datos$Y

# --- Regresion Ridge (alpha = 0) ---
modelo_ridge <- glmnet(X_matriz, Y_vector, alpha = 0)

# Seleccionar el mejor lambda via validacion cruzada
cv_ridge <- cv.glmnet(X_matriz, Y_vector, alpha = 0)
lambda_optimo_ridge <- cv_ridge$lambda.min
coef(cv_ridge, s = lambda_optimo_ridge)

# --- Regresion Lasso (alpha = 1) ---
modelo_lasso <- glmnet(X_matriz, Y_vector, alpha = 1)

cv_lasso <- cv.glmnet(X_matriz, Y_vector, alpha = 1)
lambda_optimo_lasso <- cv_lasso$lambda.min
coef(cv_lasso, s = lambda_optimo_lasso)

# --- Comparacion de coeficientes: MCO vs Ridge vs Lasso ---
cat("Coeficientes MCO:\n")
print(coef(modelo_mco))

cat("\nCoeficientes Ridge (lambda optimo):\n")
print(coef(cv_ridge, s = lambda_optimo_ridge))

cat("\nCoeficientes Lasso (lambda optimo):\n")
print(coef(cv_lasso, s = lambda_optimo_lasso))