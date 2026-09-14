# 07 · E3. Validación de los supuestos del modelo

**Curso:** Modelos Estadísticos para la toma de decisiones
**Unidad:** 2 — Modelo de Regresión Lineal Múltiple
**Fuente original:** sección `E3` de `full_context.md`

---

## Descripción corta

La validación de supuestos se realiza principalmente a través del análisis de los residuales del modelo, definidos como $\hat\varepsilon_i=e_i=(y_i-\hat y_i)$. Dado que la magnitud de $e_i$ depende de la escala de la variable respuesta, no es posible determinar directamente cuándo un residual es "grande"; por ello se recomienda usar **residuales escalados**, que transforman los residuales crudos para tener media cero y varianza aproximadamente unitaria. Existen dos versiones principales: los **residuales estandarizados** ($d_i$), que asumen varianza constante $\sigma^2$ para todos los errores, y los **residuales estudentizados** ($r_i$), que corrigen el hecho de que los residuales $e_i$ (a diferencia de los errores $\varepsilon_i$) no tienen varianza constante ni son independientes entre sí, pues $e=(I-H)Y$ con $I-H$ una matriz simétrica e idempotente, de donde $V(e_i)=\sigma^2(1-h_{ii})$. Bajo un modelo correctamente especificado, se espera que aproximadamente el 68% de los $d_i$ o $r_i$ estén entre -1 y 1, el 95% entre -2 y 2, y el 99.7% entre -3 y 3; valores con $|d_i|>3$ o $|r_i|>3$ son indicio de observaciones atípicas potenciales. Sobre el término de error se imponen cuatro condiciones: normalidad, media cero, varianza constante e independencia mutua. Estas se validan mediante herramientas específicas: normalidad con gráficos de probabilidad normal o pruebas como Shapiro-Wilk, Kolmogorov-Smirnov, Cramér-von Mises o Anderson-Darling; varianza constante con gráficos de residuales vs. valores ajustados o la prueba de Goldfeld-Quandt; e independencia con la prueba de Durbin-Watson.

## Modelamiento matemático

**Residuales crudos:**

$$
\hat\varepsilon_i = e_i = (y_i - \hat y_i), \quad i=1,\dots,n
$$

**Residuales estandarizados:**

$$
d_i = \frac{e_i}{\sqrt{MSE}}, \quad i=1,\dots,n
$$

**Vector de residuales en forma matricial:**

$$
e = (I-H)Y
$$

**Esperanza y varianza del vector de residuales:**

$$
E[e] = (I-H)E[Y] = (I-H)X\beta = X\beta - X(X'X)^{-1}X'X\beta = 0
$$

$$
V[e] = (I-H)VY' = \sigma^2(I-H)
$$

**Varianza y covarianza de residuales individuales:**

$$
V(e_i) = \sigma^2(1-h_{ii}), \qquad cov(e_i,e_j) = -\sigma^2 h_{ij}
$$

**Residuales estudentizados:**

$$
r_i = \frac{e_i}{\sqrt{MSE(1-h_{ii})}}, \quad i=1,\dots,n
$$

**Condiciones sobre los errores:**

$$
e \sim normal, \qquad E[e]=0, \qquad V[e]=\sigma^2, \qquad E[e_i,e_j]=0
$$

## Explicación del modelamiento

- Los **residuales crudos** ($e_i$) no son directamente comparables entre observaciones porque su magnitud depende de la escala de $Y$; por eso se estandarizan dividiendo entre una medida de dispersión.
- Los **residuales estandarizados** ($d_i$) asumen (incorrectamente) que todos los residuales tienen la misma varianza $MSE$, lo cual es una simplificación.
- Los **residuales estudentizados** ($r_i$) son más precisos porque usan la varianza específica de cada residual, $\sigma^2(1-h_{ii})$, donde $h_{ii}$ es el elemento diagonal de la **matriz sombrero** $H$ (leverage de la observación $i$). Esto corrige el hecho —demostrado matricialmente— de que $e=(I-H)Y$ no tiene varianza constante ni es independiente entre observaciones, a diferencia de los errores teóricos $\varepsilon$.
- En muestras grandes, $h_{ii}$ tiende a ser pequeño y relativamente uniforme, por lo que $d_i$ y $r_i$ tienden a coincidir; en muestras pequeñas o con observaciones de alto leverage, la diferencia entre ambos puede ser importante.
- La regla empírica (68%-95%-99.7%) permite usar los residuales escalados como un criterio práctico para identificar **valores atípicos**: cualquier observación con $|r_i|>3$ merece revisión.
- Cada supuesto del modelo (normalidad, varianza constante, independencia) tiene una **herramienta gráfica y una prueba formal asociada**, lo que permite pasar de una inspección visual a una conclusión estadística respaldada por un valor p.

## En cortas palabras

<aside>
💡

Este tema explica **cómo revisar si el modelo de regresión cumple sus supuestos matemáticos** (normalidad, varianza constante, independencia) usando los residuales, preferiblemente en su versión escalada (estudentizada), para detectar tanto violaciones de supuestos como observaciones atípicas.

</aside>

## Casos de uso y aplicación

- **Diagnóstico post-ajuste de cualquier modelo de regresión:** paso obligatorio antes de interpretar o usar el modelo para predicción.
- **Detección de outliers e influyentes:** usar $r_i$ junto con leverage ($h_{ii}$) y distancia de Cook para identificar observaciones problemáticas.
- **Auditoría de modelos en producción (ML/Estadística aplicada):** verificar que un modelo de regresión siga siendo válido con nuevos datos.
- **Control de calidad en procesos industriales:** validar que el modelo predictivo de un proceso cumple los supuestos antes de usarlo en decisiones operativas.
- **Investigación científica y económica:** sustentar la validez de las conclusiones inferenciales (pruebas t, F) que dependen de estos supuestos.

## Ejemplo

**Nombre script:** `validacion_supuestos.R`

```r
# -----------------------------------------------------
# validacion_supuestos.R
# Ejemplo: Validacion de supuestos con residuales
# estandarizados, estudentizados y pruebas formales
# -----------------------------------------------------

# install.packages(c("lmtest", "car"))  # si no estan instalados
library(lmtest)
library(car)

set.seed(10)

# Simular datos
n <- 50
X1 <- rnorm(n, 40, 8)
X2 <- rnorm(n, 20, 5)
Y  <- 10 + 1.5 * X1 - 0.8 * X2 + rnorm(n, 0, 5)

datos <- data.frame(Y, X1, X2)
modelo <- lm(Y ~ X1 + X2, data = datos)

# --- Residuales crudos ---
residuales <- residuals(modelo)

# --- Residuales estandarizados (d_i) ---
MSE <- sum(residuales^2) / modelo$df.residual
d_i <- residuales / sqrt(MSE)

# --- Residuales estudentizados (r_i) ---
r_i <- rstandard(modelo)   # R ya calcula esto internamente

# Observaciones atipicas potenciales (|r_i| > 3)
which(abs(r_i) > 3)

# --- Grafico de probabilidad normal de residuales ---
qqnorm(r_i)
qqline(r_i, col = "red")

# --- Prueba de normalidad: Shapiro-Wilk ---
shapiro.test(residuales)

# --- Grafico de residuales vs valores ajustados (varianza constante) ---
plot(fitted(modelo), r_i,
     main = "Residuales estudentizados vs Ajustados",
     xlab = "Valores ajustados", ylab = "Residuales estudentizados")
abline(h = 0, col = "red")

# --- Prueba de Goldfeld-Quandt (homocedasticidad) ---
gqtest(modelo)

# --- Prueba de Durbin-Watson (independencia) ---
dwtest(modelo)
```

**Interpretación esperada:** si `shapiro.test` arroja un valor p > 0.05, no se rechaza normalidad; si `gqtest` arroja un valor p > 0.05, no hay evidencia de heterocedasticidad; si el estadístico de `dwtest` está cerca de 2 (con p > 0.05), no hay evidencia de autocorrelación en los residuales. Las observaciones con $|r_i|>3$ señaladas por `which()` deben inspeccionarse manualmente como posibles atípicos.

!image.png

!image.png

### 1. Normal Q-Q Plot

Los puntos siguen bastante bien la línea diagonal roja, especialmente en la zona central. Hay una ligera desviación en las colas (extremos inferior e izquierdo), pero no es severa. Esto sugiere que el **supuesto de normalidad de los residuales es razonable**, consistente con lo que probablemente confirmó `shapiro.test()` (valor p > 0.05).

### 2. Residuales estudentizados vs Valores ajustados

Los residuales se distribuyen de forma bastante aleatoria alrededor de cero, sin un patrón claro de embudo (que indicaría heterocedasticidad) ni de curva (que indicaría no linealidad). Todos los valores están dentro del rango ±2, ninguno supera el umbral de ±3, por lo que **no hay evidencia de observaciones atípicas** ni de violación de varianza constante.

### Conclusión

Con estos dos gráficos, el modelo simulado en `validacion_supuestos.R` cumple razonablemente bien los supuestos de **normalidad** y **homocedasticidad**. Para completar la validación te faltaría revisar los resultados numéricos de:

- `shapiro.test(residuales)` → confirmar normalidad formalmente.
- `gqtest(modelo)` → confirmar homocedasticidad formalmente.
- `dwtest(modelo)` → confirmar independencia (aunque con datos simulados sin estructura temporal, se espera que no haya autocorrelación).

---
