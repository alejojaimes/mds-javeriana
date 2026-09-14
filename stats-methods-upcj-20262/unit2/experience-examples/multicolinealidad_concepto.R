# -----------------------------------------------------
# multicolinealidad_concepto.R
# Ejemplo: Ilustracion de multicolinealidad exacta
# y multicolinealidad aproximada
# -----------------------------------------------------

set.seed(77)

n <- 60

# -----------------------------------------------------
# CASO 1: Multicolinealidad EXACTA (X2 = 2*X1)
# -----------------------------------------------------
X1 <- rnorm(n, 50, 10)
X2 <- 2 * X1   # relacion lineal perfecta
Y  <- 20 + 1.5 * X1 + rnorm(n, 0, 5)

datos_exacta <- data.frame(Y, X1, X2)

# Intentar ajustar el modelo con ambas variables
modelo_exacto <- lm(Y ~ X1 + X2, data = datos_exacta)
summary(modelo_exacto)
# R detecta la dependencia y descarta X2 automaticamente (coeficiente NA)

# Verificacion algebraica: determinante de X'X
X <- cbind(1, X1, X2)
det(t(X) %*% X)  # cercano o igual a cero -> matriz singular

# -----------------------------------------------------
# CASO 2: Multicolinealidad APROXIMADA (alta correlacion, no perfecta)
# -----------------------------------------------------
X1b <- rnorm(n, 50, 10)
X2b <- 0.9 * X1b + rnorm(n, 0, 3)   # altamente correlacionada, no exacta
Yb  <- 20 + 1.5 * X1b + 0.5 * X2b + rnorm(n, 0, 5)

datos_aprox <- data.frame(Y = Yb, X1 = X1b, X2 = X2b)

cor(datos_aprox$X1, datos_aprox$X2)  # correlacion alta, ej. > 0.9

modelo_aprox <- lm(Y ~ X1 + X2, data = datos_aprox)
summary(modelo_aprox)
# Es posible que ninguno de los dos coeficientes sea individualmente
# significativo, a pesar de que el modelo en conjunto (prueba F) si lo sea

# Comparacion: modelo con una sola variable (sin colinealidad)
modelo_simple <- lm(Y ~ X1, data = datos_aprox)
summary(modelo_simple)