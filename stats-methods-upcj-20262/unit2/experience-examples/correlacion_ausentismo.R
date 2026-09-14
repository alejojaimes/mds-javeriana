# -----------------------------------------------------
# correlacion_ausentismo.R
# Ejemplo: Exploracion de correlaciones y multicolinealidad
# Dataset: ausentismo (paquete MOD)
# -----------------------------------------------------

# Cargar librerias necesarias
# install.packages("GGally")  # si no esta instalada
library(GGally)

# Cargar datos (ejemplo simulado si no se tiene el paquete MOD)
set.seed(123)
n <- 60
edad   <- round(rnorm(n, mean = 38, sd = 10))
antg   <- round(edad * 0.6 + rnorm(n, 0, 3))   # correlacionada con edad
sala   <- round(1000 + antg * 20 + rnorm(n, 0, 300))
ausen  <- round(15 - 0.2 * edad - 0.15 * antg + rnorm(n, 0, 2))
ausen  <- pmax(ausen, 0)

datos <- data.frame(ausen, edad, antg, sala)

# Matriz de correlaciones simple
matriz_cor <- cor(datos)
round(matriz_cor, 3)

# Prueba de significancia para una correlacion especifica (edad vs antg)
cor.test(datos$edad, datos$antg)

# Matriz de dispersion con correlaciones y densidades (ggpairs)
ggpairs(datos)

# Visualizacion simple con pairs()
pairs(datos)