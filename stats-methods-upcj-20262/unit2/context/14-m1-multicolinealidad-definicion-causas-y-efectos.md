# 14 · M1. Multicolinealidad (Definición, Causas y Efectos)

**Curso:** Modelos Estadísticos para la toma de decisiones
**Unidad:** 2 — Modelo de Regresión Lineal Múltiple
**Fuente original:** sección `M1` de `full_context.md`

---

## Descripción corta

La multicolinealidad es un problema común en la regresión lineal múltiple que surge cuando las variables predictoras no son independientes entre sí, sino que están interrelacionadas, dificultando determinar la **contribución individual** de cada variable en la explicación de la respuesta. A medida que la correlación entre predictoras se intensifica, la precisión de las estimaciones de los coeficientes se deteriora, complicando su interpretación y potencialmente sesgando los resultados. Ejemplos típicos incluyen el área y el número de habitaciones de una vivienda (a mayor área, más habitaciones), o las horas de estudio y las calificaciones previas de un estudiante — en ambos casos, dos predictoras capturan información parcialmente redundante. Los efectos prácticos de la multicolinealidad son: coeficientes de regresión difíciles de interpretar, **intervalos de confianza más amplios** y **pruebas de significancia menos confiables** (pudiendo mostrar variables no significativas individualmente aunque el modelo en conjunto sea altamente explicativo). Existen dos tipos: la **multicolinealidad exacta**, donde una predictora es una combinación lineal perfecta de otra(s) (ej. $X_2=2X_1$), lo que hace que la matriz de diseño $X$ no sea de rango completo y el sistema de ecuaciones normales no tenga solución única; y la **multicolinealidad aproximada**, mucho más común en la práctica, donde existe alta correlación (pero no perfecta) entre predictoras, generando coeficientes con alta variabilidad y menor confiabilidad, sin impedir matemáticamente la estimación. Para abordar este problema se recomienda el análisis de correlación entre predictoras y, de ser necesario, técnicas como reducción de dimensionalidad (PCA) o la eliminación de una de las variables altamente correlacionadas.

## Modelamiento matemático

**Caso de multicolinealidad exacta (relación lineal perfecta entre predictoras):**

X_2 = 2X_1

**Sistema matricial del modelo:**

Y = X\beta + \varepsilon

**Condición de rango completo requerida para estimación (violada en multicolinealidad exacta):**

rango(X) < p \quad \Rightarrow \quad X'X \text{ no es invertible}

**Consecuencia sobre las ecuaciones normales (sin solución única):**

X'X\hat\beta = X'y \quad \text{no tiene solución única si } \det(X'X)=0

**Efecto sobre la varianza de los coeficientes (multicolinealidad aproximada):**

V(\hat\beta) = \sigma^2(X'X)^{-1}

A medida que aumenta la correlación entre predictoras, los elementos de $(X'X)^{-1}$ (y por tanto las varianzas $V(\hat\beta_j)$) se inflan considerablemente, aunque $(X'X)^{-1}$ siga existiendo.

## Explicación del modelamiento

- En la **multicolinealidad exacta**, la dependencia lineal perfecta entre columnas de $X$ hace que $\det(X'X)=0$, es decir, $X'X$ es una **matriz singular** (concepto revisado en álgebra lineal) y por tanto no invertible: el estimador $\hat\beta=(X'X)^{-1}X'y$ simplemente **no puede calcularse**, porque existen infinitas combinaciones de coeficientes que ajustan igual de bien los datos.
- En la **multicolinealidad aproximada**, $X'X$ sigue siendo invertible (el determinante no es exactamente cero), pero se acerca a la singularidad: esto hace que $(X'X)^{-1}$ tenga elementos muy grandes en su diagonal, **inflando la varianza** de los estimadores $\hat\beta_j$ sin afectar su insesgadez.
- Esta inflación de varianza explica por qué, en presencia de multicolinealidad, es común observar un modelo con **$R^2$ alto y significativo en conjunto** (prueba F global), pero con **coeficientes individuales no significativos** (pruebas t con p-valores altos) — el modelo predice bien, pero no logra "separar" el efecto específico de cada predictora correlacionada.
- Geométricamente, cuando dos predictoras están muy correlacionadas, es difícil para el algoritmo de mínimos cuadrados determinar "quién" de las dos variables es responsable de explicar la variación en $Y$, y pequeños cambios en los datos pueden generar grandes cambios en la distribución del "crédito" (coeficientes) entre ambas variables.

## En cortas palabras

La multicolinealidad ocurre cuando las variables predictoras de un modelo están correlacionadas entre sí, lo cual hace que sea difícil saber **cuánto aporta cada variable por separado** a la explicación de la respuesta, generando coeficientes inestables y poco confiables aunque el modelo en su conjunto siga siendo útil para predecir.

## Casos de uso y aplicación

- **Modelos inmobiliarios:** área construida y número de habitaciones suelen estar correlacionadas.
- **Modelos educativos:** horas de estudio y calificaciones previas pueden capturar información redundante sobre el desempeño académico.
- **Modelos financieros:** múltiples indicadores macroeconómicos (inflación, tasa de interés, tipo de cambio) frecuentemente se mueven juntos.
- **Modelos de marketing:** inversión en distintos canales publicitarios (TV, digital, radio) puede estar correlacionada si las campañas se ejecutan de forma simultánea.
- **Diagnóstico previo a cualquier regresión múltiple:** revisar la matriz de correlaciones entre predictoras antes de interpretar coeficientes individuales, como paso estándar de buenas prácticas.

## Ejemplo

**Nombre script:** `multicolinealidad_concepto.R`

```r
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
```

**Interpretación esperada:** en el **caso 1**, R mostrará un coeficiente `NA` para `X2` (o un error de rango deficiente), evidenciando que la multicolinealidad exacta impide estimar el modelo completo. En el **caso 2**, `cor(X1, X2)` mostrará una correlación alta (pero no 1), y es probable que en `summary(modelo_aprox)` ninguno de los coeficientes de `X1` o `X2` resulte individualmente significativo (p-valor alto), a pesar de que la prueba F global del modelo sí sea significativa — ilustrando el efecto clásico de la multicolinealidad aproximada sobre la inferencia individual.

---
