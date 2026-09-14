# 08 · I1. Inferencia sobre los parámetros

**Curso:** Modelos Estadísticos para la toma de decisiones
**Unidad:** 2 — Modelo de Regresión Lineal Múltiple
**Fuente original:** sección `I1` de `full_context.md`

---

## Descripción corta

La inferencia sobre los parámetros del MRLM ($\beta_i$) permite obtener conclusiones estadísticamente respaldadas, reconociendo que los datos provienen de una muestra y por tanto contienen incertidumbre. Bajo los supuestos del modelo, se demuestra que el estadístico $T_j=(\hat\beta_j-\beta_j)/se(\hat\beta_j)$ sigue una distribución t-Student con $(n-p)$ grados de libertad, lo cual es la base para construir **pruebas de hipótesis** e **intervalos de confianza** sobre cada uno de los $(k+1)$ coeficientes del modelo. Las pruebas de hipótesis más comunes son las de **significancia individual** ($H_0:\beta_j=0$ vs $H_1:\beta_j\neq 0$), donde un valor-p bajo lleva a rechazar $H_0$ y concluir que la variable predictora correspondiente es significativa. De forma análoga, se construye un intervalo de confianza del $(1-\alpha)%$ para $\beta_j$ usando el percentil de la t-Student. Adicionalmente, la interpretación de los coeficientes depende de la **escala de medición** de las variables involucradas (transformaciones logarítmicas o no): en el modelo **lin-lin** un cambio unitario en $X_1$ genera un cambio de $\beta_1$ unidades en $Y$; en el **log-lin**, un cambio unitario en $X_1$ genera un cambio porcentual de $\beta_1\times100%$ en $Y$; en el **lin-log**, una variación del 1% en $X_1$ genera un cambio de $\beta_1/100$ unidades en $Y$; y en el **log-log**, un cambio del 1% en $X_1$ genera un cambio del $\beta_1$ por ciento en $Y$ (interpretación de elasticidad).

## Modelamiento matemático

**Estadístico de prueba general para el j-ésimo parámetro:**

T_j = \frac{\hat\beta_j - \beta_j}{se(\hat\beta_j)} \sim t_{n-p}, \quad j=0,1,\dots,k

**Error estándar del estimador:**

se(\hat\beta_j) = \sqrt{\hat V(\hat\beta_j)}

**Prueba de hipótesis general sobre un valor específico $B_{j,0}$:**

H_0: \beta_j = B_{j,0} \quad \text{vs} \quad H_1: \beta_j \neq B_{j,0}, \quad B_{j,0}\in\mathbb{R}

T_{j,0} = \frac{\hat\beta_j - B_{j,0}}{se(\hat\beta_j)} \overset{bajo\ H_0}{\sim} t_{n-p}

**Prueba de significancia individual (caso particular, $B_{j,0}=0$):**

H_0: \beta_j = 0 \quad \text{vs} \quad H_1: \beta_j \neq 0

T_{j,0} = \frac{\hat\beta_j}{se(\hat\beta_j)} \overset{bajo\ H_0}{\sim} t_{n-p}

**Intervalo de confianza del $(1-\alpha)%$ para $\beta_j$:**

\hat\beta_j \pm t_{\alpha/2,\ n-p}\ se(\hat\beta_j)

**Modelo lin-lin:**

Y_i = \beta_0 + \beta_1 X_{i1} + \cdots

**Modelo log-lin:**

\log(Y_i) = \beta_0 + \beta_1 X_{i1} + \cdots

**Modelo lin-log:**

Y_i = \beta_0 + \beta_1\log(X_{i1}) + \cdots

**Modelo log-log:**

\log(Y_i) = \beta_0 + \beta_1\log(X_{i1}) + \cdots

## Explicación del modelamiento

- El estadístico $T_j$ compara la **distancia entre el estimador y el valor hipotético** ($\hat\beta_j-B_{j,0}$), medida en unidades de error estándar. Bajo $H_0$ esta distancia debería ser pequeña (cercana a cero en unidades de $se$), por lo que valores muy alejados de cero llevan a rechazar $H_0$.
- La distribución **t-Student con $(n-p)$ grados de libertad** aparece porque $\sigma^2$ es desconocido y se reemplaza por su estimador MSE; esto introduce una fuente adicional de variabilidad que hace que la distribución exacta no sea normal sino t (se aproxima a normal cuando $n-p$ es grande).
- La **prueba de significancia individual** es la más usada en la práctica: si no se rechaza $H_0:\beta_j=0$, no hay evidencia estadística de que esa variable aporte información relevante al modelo (controlando por las demás predictoras).
- El **intervalo de confianza** para $\beta_j$ ofrece un rango de valores plausibles para el parámetro poblacional; si el intervalo no contiene el cero, es equivalente a rechazar $H_0:\beta_j=0$ con nivel de significancia $\alpha$.
- La **interpretación de los coeficientes** cambia radicalmente según la transformación aplicada a $Y$ y/o $X$: los modelos con logaritmo natural convierten cambios aditivos en cambios porcentuales (aproximados), lo cual es especialmente útil en economía para interpretar **elasticidades** (modelo log-log) o tasas de crecimiento (modelo log-lin).

## En cortas palabras

Este tema permite **determinar si cada variable predictora realmente influye de forma significativa sobre la variable respuesta**, y da las herramientas (pruebas de hipótesis, intervalos de confianza) para cuantificar esa influencia con un nivel de confianza estadístico, además de enseñar cómo interpretar correctamente los coeficientes según la escala de las variables (niveles, porcentajes o elasticidades).

## Casos de uso y aplicación

- **Selección de variables:** identificar qué predictoras son estadísticamente significativas para simplificar el modelo.
- **Economía y finanzas:** interpretar elasticidades de demanda/oferta usando modelos log-log.
- **Estudios de crecimiento (biología, demografía):** usar modelos log-lin para interpretar tasas de crecimiento porcentual.
- **Reportes ejecutivos y toma de decisiones:** construir intervalos de confianza para comunicar la incertidumbre de un efecto estimado (ej. "el aumento en publicidad genera entre 2 y 5 unidades más de venta con 95% de confianza").
- **Validación de teorías o hipótesis de negocio:** contrastar si un coeficiente iguala un valor teórico específico ($B_{j,0}\neq 0$), no solo si es distinto de cero.

## Ejemplo

**Nombre script:** `inferencia_parametros.R`

```r
# -----------------------------------------------------
# inferencia_parametros.R
# Ejemplo: Pruebas de hipotesis e intervalos de confianza
# sobre los parametros del modelo, y comparacion de
# interpretaciones lin-lin, log-lin, lin-log, log-log
# -----------------------------------------------------

set.seed(55)

# Simular datos
n <- 60
X1 <- runif(n, 10, 100)     # ej. inversion en publicidad
X2 <- runif(n, 1, 50)       # ej. precio del producto
Y  <- 20 + 0.8 * X1 - 1.2 * X2 + rnorm(n, 0, 15)
Y  <- pmax(Y, 1)  # asegurar valores positivos para logaritmos

datos <- data.frame(Y, X1, X2)

# --- Modelo lin-lin ---
modelo_linlin <- lm(Y ~ X1 + X2, data = datos)
summary(modelo_linlin)

# --- Intervalos de confianza para los parametros (95%) ---
confint(modelo_linlin, level = 0.95)

# --- Prueba de hipotesis manual para beta_1 (H0: beta1 = 0) ---
coefs <- summary(modelo_linlin)$coefficients
beta1_hat <- coefs["X1", "Estimate"]
se_beta1  <- coefs["X1", "Std. Error"]
t_stat    <- beta1_hat / se_beta1
gl        <- modelo_linlin$df.residual
valor_p   <- 2 * pt(-abs(t_stat), df = gl)

cat("T calculado:", t_stat, "\n")
cat("Valor p:", valor_p, "\n")

# --- Prueba de hipotesis con valor especifico (H0: beta1 = 1) ---
B0 <- 1
t_stat_B0 <- (beta1_hat - B0) / se_beta1
valor_p_B0 <- 2 * pt(-abs(t_stat_B0), df = gl)
cat("T (H0: beta1 = 1):", t_stat_B0, " | Valor p:", valor_p_B0, "\n")

# --- Modelo log-lin: interpretacion porcentual de beta1 ---
modelo_loglin <- lm(log(Y) ~ X1 + X2, data = datos)
summary(modelo_loglin)
# beta1 * 100 = cambio porcentual en Y por unidad de X1

# --- Modelo lin-log: interpretacion por variacion de 1% en X1 ---
modelo_linlog <- lm(Y ~ log(X1) + X2, data = datos)
summary(modelo_linlog)
# beta1 / 100 = cambio en unidades de Y por 1% de cambio en X1

# --- Modelo log-log: interpretacion de elasticidad ---
modelo_loglog <- lm(log(Y) ~ log(X1) + log(X2), data = datos)
summary(modelo_loglog)
# beta1 = cambio porcentual en Y por 1% de cambio en X1 (elasticidad)
```

**Interpretación esperada:** en `modelo_linlin`, el valor p asociado a `X1` en `summary()` debe coincidir con el `valor_p` calculado manualmente, confirmando la fórmula del estadístico t. Los `confint()` deben ser consistentes con los coeficientes y sus errores estándar. Al comparar los cuatro modelos (lin-lin, log-lin, lin-log, log-log), el coeficiente de `X1` cambia de interpretación: unidades absolutas, porcentaje, unidades por 1% de cambio, y elasticidad, respectivamente — aunque los datos subyacentes sean los mismos.

---
