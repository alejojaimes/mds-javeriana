# 10 · I3. Inferencia sobre media y pronósticos

**Curso:** Modelos Estadísticos para la toma de decisiones
**Unidad:** 2 — Modelo de Regresión Lineal Múltiple
**Fuente original:** sección `I3` de `full_context.md`

---

## Descripción corta

Este tema distingue dos problemas de inferencia distintos pero relacionados: estimar la **respuesta media** $E[Y|x_0]$ en un punto específico de las predictoras, y predecir un **valor futuro individual** $Y_0$ (no observado) en ese mismo punto. Dado un vector de valores $x_0=[1, x_{01}, x_{02},\dots,x_{0k}]$, la respuesta media es $\mu_{Y|x_0}=x_0\beta$ y se estima mediante el valor ajustado $\hat Y_0=x_0\hat\beta$, el cual es un **estimador insesgado** de la media, con varianza $\sigma^2x_0(X'X)^{-1}x_0'$. Bajo normalidad de los errores, $\hat Y_0$ es normal (por ser combinación lineal de los $\hat\beta_j$), lo que permite construir pruebas de hipótesis e intervalos de confianza para la respuesta media usando un estadístico t-Student. El caso de **predicción de un valor futuro** es distinto: aunque también se usa $\hat Y_0$ como predicción puntual, este no es insesgado para $Y_0$ individualmente, y el error de predicción $Y_0-\hat Y_0$ tiene una varianza mayor, pues suma la variabilidad de $\hat Y_0$ **más** la variabilidad propia del valor futuro $Y_0$ ($\sigma^2[1+x_0(X'X)^{-1}x_0']$). Esto hace que el **intervalo de predicción** sea siempre más ancho que el intervalo de confianza para la media, en el mismo punto $x_0$. Finalmente, se advierte sobre el riesgo de la **extrapolación**: no basta con que cada componente de $x_0$ esté dentro del rango individual de cada predictora, sino que $x_0$ debe pertenecer a la región de observación conjunta de los datos.

## Modelamiento matemático

**Respuesta desconocida en x0:**

Y_0 = x_0\beta + \varepsilon_0

**Respuesta media en x0:**

\mu_{Y|x_0} = E[Y|x_0] = x_0\beta = \beta_0 + \beta_1x_{01} + \beta_2x_{02} + \cdots + \beta_kx_{0k}

**Valor ajustado (estimador de la respuesta media):**

\hat Y_0 = x_0\hat\beta = \hat\beta_0 + \hat\beta_1x_{01} + \hat\beta_2x_{02} + \cdots + \hat\beta_kx_{0k}

**Insesgadez de Y_hat_0:**

E[\hat Y_0] = x_0E[\hat\beta] = x_0\beta = E[Y|x_0]

**Varianza de Y_hat_0:**

V[\hat Y_0] = x_0V[\hat\beta]x_0' = \sigma^2x_0(X'X)^{-1}x_0'

**Varianza estimada:**

\hat V[\hat Y_0] = MSE\ x_0(X'X)^{-1}x_0'

**Distribución de Y_hat_0:**

\hat Y_0 \sim N\left(E[Y|x_0],\ \sigma^2x_0(X'X)^{-1}x_0'\right)

**Estadístico t para la respuesta media:**

T = \frac{\hat Y_0 - E[Y|x_0]}{se(\hat Y_0)} \sim t_{n-p}, \qquad se(\hat Y_0)=\sqrt{V[\hat Y_0]}

**Prueba de hipótesis sobre la respuesta media:**

H_0: \mu_{Y|x_0}=c \quad \text{vs} \quad H_1: \mu_{Y|x_0}\neq c, \quad c\in\mathbb{R}

T_0 = \frac{\hat Y_0 - c}{se(\hat Y_0)} \overset{bajo\ H_0}{\sim} t_{n-p}

**IC del (1-α)100% para la respuesta media:**

\hat y_0 \pm t_{\alpha/2,\ n-p}\ se(\hat Y_0)

**Varianza del error de predicción (valor futuro):**

V[Y_0-\hat Y_0] = V[Y_0]+V[\hat Y_0] = \sigma^2\left[1+x_0(X'X)^{-1}x_0'\right]

**Varianza estimada del error de predicción:**

\hat V[Y_0-\hat Y_0] = MSE\left[1+x_0(X'X)^{-1}x_0'\right]

**Estadístico t para el valor futuro:**

T = \frac{Y_0-\hat Y_0}{se(Y_0-\hat Y_0)} \sim t_{n-p}, \qquad se(Y_0-\hat Y_0)=\sqrt{\hat V[Y_0-\hat Y_0]}

**IC (intervalo de predicción) del (1-α)100% para un valor futuro Y0:**

\hat Y_0 \pm t_{\alpha/2,\ n-p}\ se(Y_0-\hat Y_0)

## Explicación del modelamiento

- La diferencia clave entre los dos problemas está en **qué se está estimando**: la respuesta media (un parámetro poblacional fijo, $E[Y|x_0]$) frente a un valor individual futuro (una variable aleatoria, $Y_0$, que aún no ha ocurrido).
- Ambos usan el **mismo punto estimado** $\hat Y_0=x_0\hat\beta$, pero la **varianza del error** es distinta: para la media solo hay incertidumbre sobre $\hat\beta$; para el valor futuro se suma **además** la variabilidad natural de $Y_0$ alrededor de su media ($\sigma^2$ adicional), por eso el intervalo de predicción es siempre más ancho: $[1+x_0(X'X)^{-1}x_0']$ vs. $x_0(X'X)^{-1}x_0'$.
- $Y_0$ y $\hat Y_0$ son **estadísticamente independientes** porque el valor futuro no participó en la estimación de $\hat\beta$; esta independencia es lo que permite sumar directamente las varianzas ($V[Y_0-\hat Y_0]=V[Y_0]+V[\hat Y_0]$).
- La insesgadez de $\hat Y_0$ para la media se hereda directamente de la insesgadez de $\hat\beta$, mediante la propiedad de esperanza de transformaciones lineales ($E[Ay]=AE[y]$).
- El término $x_0(X'X)^{-1}x_0'$ (a veces llamado **leverage** del punto $x_0$) crece cuando $x_0$ se aleja del "centro" de los datos observados — esto explica matemáticamente por qué **extrapolar** (predecir fuera de la región de datos observados) genera intervalos mucho más amplios y predicciones menos confiables.

## En cortas palabras

Este tema enseña a diferenciar entre **"¿cuál es el promedio esperado de Y en este punto?"** (respuesta media, intervalo más angosto) y **"¿qué valor específico tomará Y la próxima vez?"** (pronóstico individual, intervalo más ancho), y advierte que predecir fuera del rango de datos observados (extrapolar) es riesgoso y poco confiable.

## Casos de uso y aplicación

- **Pronóstico de demanda o ventas:** predecir el valor específico de ventas del próximo mes (intervalo de predicción) vs. el promedio esperado de ventas en esas condiciones (intervalo de confianza para la media).
- **Control de calidad industrial:** estimar el rango esperado de una medición futura de un proceso bajo ciertas condiciones operativas.
- **Medicina y salud pública:** predecir un valor clínico individual de un paciente nuevo vs. estimar el valor medio esperado en un grupo con características similares.
- **Finanzas:** proyección de un indicador financiero futuro con su correspondiente banda de incertidumbre.
- **Evaluación de riesgo de extrapolación:** antes de usar el modelo para nuevas combinaciones de predictoras, verificar que estén dentro de la región conjunta observada.

## Ejemplo

**Nombre script:** `inferencia_respuesta_prediccion.R`

```r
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
```

**Interpretación esperada:** el `IC_prediccion` debe ser siempre más ancho que el `IC_media` para el mismo punto `x0`, confirmando que predecir un valor individual conlleva mayor incertidumbre que estimar el promedio. Al evaluar en `x0_extrapolado` (con `X1=150`, fuera del rango observado `[10,60]`), el intervalo resultante será notablemente más amplio, ilustrando el riesgo de extrapolar fuera de la región de datos observados.

---
