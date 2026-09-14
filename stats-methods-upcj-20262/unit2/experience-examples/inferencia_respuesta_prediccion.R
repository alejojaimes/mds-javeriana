# -----------------------------------------------------
# inferencia_respuesta_prediccion.R
# Ejemplo: Intervalo de confianza para la respuesta media
# vs. Intervalo de prediccion para un valor futuro
# -----------------------------------------------------

set.seed(30)

# Simular datos
n <- 50
X1 <- runif(n, 10, 60)     # ej. temperatura
X2 <- runif(n, 1, 20)      # ej. presion
Y  <- 15 + 0.9 * X1 + 1.4 * X2 + rnorm(n, 0, 6)

datos <- data.frame(Y, X1, X2)
modelo <- lm(Y ~ X1 + X2, data = datos)
summary(modelo)

# Punto de interes x0 (dentro del rango observado)
x0 <- data.frame(X1 = 35, X2 = 10)

# --- Intervalo de confianza para la RESPUESTA MEDIA E[Y|x0] ---
IC_media <- predict(modelo, newdata = x0, interval = "confidence", level = 0.95)
print(IC_media)

# --- Intervalo de PREDICCION para un valor futuro Y0 ---
IC_prediccion <- predict(modelo, newdata = x0, interval = "prediction", level = 0.95)
print(IC_prediccion)

# --- Comparacion del ancho de ambos intervalos ---
ancho_media <- IC_media[, "upr"] - IC_media[, "lwr"]
ancho_prediccion <- IC_prediccion[, "upr"] - IC_prediccion[, "lwr"]

cat("Ancho IC para la media:", ancho_media, "\n")
cat("Ancho IC de prediccion:", ancho_prediccion, "\n")
cat("El intervalo de prediccion es mas ancho:", ancho_prediccion > ancho_media, "\n")

# --- Advertencia de extrapolacion: punto fuera del rango observado ---
x0_extrapolado <- data.frame(X1 = 150, X2 = 10)  # X1 fuera del rango [10,60]
range(datos$X1)  # verificar el rango real de X1

IC_extrapolado <- predict(modelo, newdata = x0_extrapolado, interval = "prediction", level = 0.95)
print(IC_extrapolado)
# Este intervalo sera mucho mas ancho, evidenciando el riesgo de extrapolar