# -----------------------------------------------------
# mrlm_precio_vivienda.R
# Ejemplo: Modelo de Regresión Lineal Múltiple en R
# Predicción del precio de una vivienda
# -----------------------------------------------------

# Datos simulados
set.seed(123)
n <- 50
area       <- rnorm(n, mean = 120, sd = 30)     # m2
habitaciones <- sample(1:5, n, replace = TRUE)  # numero de habitaciones
antiguedad  <- rnorm(n, mean = 15, sd = 8)       # anios

# Variable respuesta (precio en millones), con relacion lineal + ruido
precio <- 50 + 1.8 * area + 12 * habitaciones - 0.9 * antiguedad + rnorm(n, 0, 10)

datos <- data.frame(precio, area, habitaciones, antiguedad)

# Ajuste del modelo de regresión lineal múltiple
modelo <- lm(precio ~ area + habitaciones + antiguedad, data = datos)

# Resumen del modelo: coeficientes, p-valores, R^2
summary(modelo)

# Predicción para una vivienda nueva
nueva_vivienda <- data.frame(area = 100, habitaciones = 3, antiguedad = 5)
predict(modelo, newdata = nueva_vivienda)

# Diagnostico de supuestos (normalidad, homocedasticidad)
par(mfrow = c(2, 2))
plot(modelo)