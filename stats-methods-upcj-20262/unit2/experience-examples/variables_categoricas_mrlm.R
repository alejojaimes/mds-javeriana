# -----------------------------------------------------
# variables_categoricas_mrlm.R
# Ejemplo: Inclusion de variables categoricas (dummy)
# en un modelo de regresion lineal multiple
# -----------------------------------------------------

set.seed(50)

# Simular datos: variable categorica 'finca' con 3 niveles
n <- 90
finca <- factor(rep(c("FINCA_1", "FINCA_2", "FINCA_3"), each = n/3))

# Simular peso con efectos diferenciales por finca
peso <- ifelse(finca == "FINCA_1", rnorm(n, 13, 5),
               ifelse(finca == "FINCA_2", rnorm(n, 23, 5),
                      rnorm(n, 20, 5)))

datos <- data.frame(peso, finca)

# --- R genera automaticamente las variables dummy (referencia: FINCA_1) ---
modelo <- lm(peso ~ finca, data = datos)
summary(modelo)

# --- Ver como R codifico las variables dummy internamente ---
contrasts(datos$finca)

# --- Construccion MANUAL de las variables binarias (equivalente) ---
datos$D2 <- ifelse(datos$finca == "FINCA_2", 1, 0)
datos$D3 <- ifelse(datos$finca == "FINCA_3", 1, 0)

modelo_manual <- lm(peso ~ D2 + D3, data = datos)
summary(modelo_manual)

# --- Verificar que ambos modelos dan los mismos coeficientes ---
coef(modelo)
coef(modelo_manual)

# --- Cambiar la categoria de referencia (ej. a FINCA_2) ---
datos$finca_releveled <- relevel(datos$finca, ref = "FINCA_2")
modelo_releveled <- lm(peso ~ finca_releveled, data = datos)
summary(modelo_releveled)