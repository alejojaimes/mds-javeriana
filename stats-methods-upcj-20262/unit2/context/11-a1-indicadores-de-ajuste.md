# 11 · A1. Indicadores de ajuste

**Curso:** Modelos Estadísticos para la toma de decisiones
**Unidad:** 2 — Modelo de Regresión Lineal Múltiple
**Fuente original:** sección `A1` de `full_context.md`

---

## Descripción corta

Una observación es **influencial** si su exclusión del modelo causa cambios importantes en la ecuación de regresión ajustada, es decir, si "hala" al modelo hacia su dirección al tener un impacto notable sobre los coeficientes estimados. Estas observaciones se caracterizan por tener un valor moderadamente inusual tanto en el espacio de las predictoras (puntos de balanceo o leverage) como en la respuesta (atípicas). El análisis de influencia se realiza **después** de identificar observaciones atípicas y puntos de balanceo, evaluando si estas efectivamente alteran el ajuste del modelo. Existen tres diagnósticos principales: la **Distancia de Cook** ($D_i$), que mide la distancia cuadrática entre el estimador $\hat\beta$ obtenido con todas las observaciones y el que se obtendría al eliminar la observación $i$-ésima, considerándose influencial si $D_i>1$; el **DFFITS**, que mide cuántas desviaciones estándar se mueve el valor ajustado $\hat Y_i$ al omitir la observación $i$, considerándose influencial si $|DFFITS_i|>2\sqrt{p/n}$; y el **DFBETAS**, que mide cuánto cambia específicamente el $j$-ésimo coeficiente $\hat\beta_j$ (en unidades de desviación estándar) al omitir la observación $i$, considerándose influencial si $|DFBETAS_{j(i)}|>2/\sqrt{n}$. Estos tres indicadores pueden verse afectados tanto por un error de ajuste grande (residual atípico) como por un balanceo alto (leverage), por lo que cualquier observación señalada por estos criterios debe investigarse más a fondo antes de decidir si se excluye o se mantiene en el modelo.

## Modelamiento matemático

**Distancia de Cook:**

D_i = \frac{(\hat\beta_{(i)}-\hat\beta)'X'X(\hat\beta_{(i)}-\hat\beta)}{p\ MSE} = \frac{r_i^2}{p}\left(\frac{h_{ii}}{1-h_{ii}}\right), \quad i=1,\dots,n

**Criterio de influencia (Distancia de Cook):**

D_i > 1 \quad (\text{dado que } f_{0.5,\ p,\ n-p}\approx 1)

**DFFITS:**

DFFITS_i = \frac{\hat Y_i-\hat Y_{(i)}}{\sqrt{MSE_{(i)}h_{ii}}} = \frac{e_i}{\sqrt{MSE_{(i)}(1-h_{ii})}}\left(\frac{h_{ii}}{1-h_{ii}}\right)^{1/2}

**Criterio de influencia (DFFITS):**

|DFFITS_i| > 2\sqrt{\frac{p}{n}}

**DFBETAS:**

DFBETAS_{j(i)} = \frac{\hat\beta_j-\hat\beta_{j(i)}}{\sqrt{MSE_{(i)}\ c_{jj}}}

**Criterio de influencia (DFBETAS):**

|DFBETAS_{j(i)}| > \frac{2}{\sqrt{n}}

donde $\hat\beta_{(i)}$, $\hat Y_{(i)}$ y $MSE_{(i)}$ son, respectivamente, el vector de parámetros, el valor ajustado y el cuadrado medio del error obtenidos al reajustar el modelo **sin** la observación $i$; $h_{ii}$ es el leverage de la observación $i$ (elemento diagonal de la matriz sombrero $H$); $c_{jj}$ es el $j$-ésimo elemento diagonal de $(X'X)^{-1}$; y $r_i$ es el residual estudentizado.

## Explicación del modelamiento

- La **Distancia de Cook** resume en un solo número el efecto **conjunto** de la observación $i$ sobre **todos** los coeficientes simultáneamente: combina el residual estudentizado al cuadrado ($r_i^2$, qué tan atípica es en $Y$) con el leverage ($h_{ii}/(1-h_{ii})$, qué tan atípica es en $X$). Una observación necesita ser inusual en **ambos** sentidos (o muy inusual en uno de ellos) para tener $D_i$ alto.
- El **DFFITS** es análogo pero mide el impacto sobre **un único valor ajustado** ($\hat Y_i$), expresado en unidades de desviación estándar — permite ver si el propio punto se "auto-predice" de forma muy distinta cuando participa vs. cuando no participa en el ajuste.
- El **DFBETAS** es el más específico de los tres: en vez de mirar el efecto global, aísla el impacto sobre **cada coeficiente individual** $\hat\beta_j$, lo cual es útil cuando interesa saber si una observación está distorsionando particularmente la pendiente de una variable predictora concreta.
- Los tres diagnósticos comparten la misma lógica de "leave-one-out" (dejar una observación fuera y comparar), pero calculada de forma eficiente mediante fórmulas algebraicas basadas en $h_{ii}$, sin necesidad de reajustar literalmente $n$ modelos distintos.
- Es importante notar que estos diagnósticos **no distinguen la causa** de la influencia: una observación puede aparecer señalada porque tiene un residual grande, porque tiene leverage alto, o por ambas razones combinadas — de ahí la recomendación de siempre investigar manualmente cualquier punto detectado, en vez de eliminarlo automáticamente.

## En cortas palabras

Este tema enseña a **identificar qué observaciones específicas están "controlando" o distorsionando el modelo ajustado**, de modo que se pueda decidir con criterio si esos puntos son errores de datos, casos legítimos pero especiales, o simplemente parte natural de la variabilidad de los datos.

## Casos de uso y aplicación

- **Auditoría de calidad de datos:** detectar posibles errores de captura o medición antes de reportar resultados de un modelo.
- **Análisis financiero y de riesgo:** identificar transacciones o clientes atípicos que distorsionan modelos de scoring o predicción de riesgo.
- **Estudios clínicos y biomédicos:** detectar pacientes con características extremas que podrían sesgar las conclusiones de un modelo de dosis-respuesta.
- **Control de procesos industriales:** identificar lotes o condiciones de operación inusuales que afectan de forma desproporcionada el modelo de calidad.
- **Validación de modelos antes de producción:** asegurar que ningún punto individual domine excesivamente las predicciones de un modelo que se usará para decisiones futuras.

## Ejemplo

**Nombre script:** `observaciones_influenciales.R`

```r
# -----------------------------------------------------
# observaciones_influenciales.R
# Ejemplo: Diagnostico de observaciones influenciales
# usando Distancia de Cook, DFFITS y DFBETAS
# -----------------------------------------------------

set.seed(15)

# Simular datos normales
n <- 40
X1 <- rnorm(n, 50, 10)
X2 <- rnorm(n, 20, 5)
Y  <- 10 + 1.2 * X1 + 0.8 * X2 + rnorm(n, 0, 5)

# Introducir una observacion influencial (outlier en X y en Y)
X1[40] <- 120   # punto de balanceo (leverage alto)
Y[40]  <- 300   # ademas atipica en Y

datos <- data.frame(Y, X1, X2)
modelo <- lm(Y ~ X1 + X2, data = datos)

p <- length(coef(modelo))  # numero de parametros (incluye intercepto)

# --- 1. Distancia de Cook ---
cooksd <- cooks.distance(modelo)
plot(cooksd, type = "h", main = "Distancia de Cook", ylab = "D_i")
abline(h = 1, col = "red", lty = 2)
which(cooksd > 1)  # observaciones influenciales segun Cook

# --- 2. DFFITS ---
dffits_vals <- dffits(modelo)
umbral_dffits <- 2 * sqrt(p / n)
plot(dffits_vals, type = "h", main = "DFFITS", ylab = "DFFITS_i")
abline(h = c(-umbral_dffits, umbral_dffits), col = "red", lty = 2)
which(abs(dffits_vals) > umbral_dffits)

# --- 3. DFBETAS ---
dfbetas_vals <- dfbetas(modelo)
umbral_dfbetas <- 2 / sqrt(n)
head(dfbetas_vals)

# Observaciones influenciales para el coeficiente de X1
which(abs(dfbetas_vals[, "X1"]) > umbral_dfbetas)

# --- Resumen combinado con influence.measures() ---
summary(influence.measures(modelo))
```

**Interpretación esperada:** la observación 40 (introducida deliberadamente como atípica y de alto leverage) debería aparecer marcada como influencial en al menos uno de los tres diagnósticos — típicamente con $D_{40}>1$, $|DFFITS_{40}|$ por encima del umbral, y un `dfbetas` alto para el coeficiente de `X1`. La función `influence.measures()` resume automáticamente los tres criterios y marca con asterisco (`*`) las observaciones detectadas como influenciales en la salida de consola.

---
