# 06 · E2. Propiedades de los estimadores MCO

**Curso:** Modelos Estadísticos para la toma de decisiones
**Unidad:** 2 — Modelo de Regresión Lineal Múltiple
**Fuente original:** sección `E2` de `full_context.md`

---

## Descripción corta

Un estimador estadístico es una función de los valores muestrales usada para aproximar un parámetro poblacional desconocido, denotado $\hat\theta$ frente a su parámetro $\theta$. Como los datos provienen de una muestra, el estimador varía de muestra a muestra, convirtiéndose en una variable aleatoria caracterizable por un modelo de probabilidad (t-Student para los $\hat\beta_i$, bajo normalidad de los errores). Las propiedades deseables de un estimador son: **insesgadez** (su valor esperado es igual al parámetro), **consistencia** (aunque sesgado, se vuelve insesgado al crecer el tamaño de muestra), **eficiencia** (menor varianza entre estimadores insesgados) y **robustez** (mantiene insesgadez pese a datos atípicos). En el modelo de regresión lineal múltiple, el estimador $\hat\beta=(X'X)^{-1}X'y$ cumple propiedades notables: coincide con el estimador de máxima verosimilitud bajo normalidad, es **insesgado** ($E[\hat\beta]=\beta$), y su matriz de varianzas-covarianzas es $V(\hat\beta)=\sigma^2(X'X)^{-1}$. Como $\hat\beta$ es una combinación lineal de las observaciones $y$ (que son normales), cada $\hat\beta_j$ también sigue una distribución normal. Dado que $\sigma^2$ es desconocido en la práctica, se estima mediante el **Cuadrado Medio del Error (MSE)**, lo que permite obtener una estimación práctica de la matriz de varianzas-covarianzas de $\hat\beta$ y, con ello, construir los errores estándar necesarios para la inferencia sobre los parámetros del modelo.

## Modelamiento matemático

**Insesgadez de un estimador (definición general):**

$$
E[\hat\theta] = \theta
$$

**Ejemplo de estimador sesgado pero consistente (varianza muestral con denominador n):**

$$
s^2 = \frac{\sum_{i=1}^{n}(x_i-\bar x)^2}{n}, \qquad E[s^2] = \frac{(n-1)\sigma^2}{n}
$$

**Insesgadez de $\hat\beta$:**

$$
E[\hat\beta] = E[(X'X)^{-1}X'y] = \beta
$$

**Demostración (con $A=(X'X)^{-1}X'$ matriz de constantes):**

$$
E[\hat\beta] = E[Ay] = AE[y] = AX\beta = (X'X)^{-1}X'X\beta = \beta
$$

**Matriz de varianzas-covarianzas de $\hat\beta$:**

$$
V(\hat\beta) = \sigma^2(X'X)^{-1}
$$

**Demostración:**

$$
V[\hat\beta] = V[Ay] = AV[y]A' = A\sigma^2I_nA' = \sigma^2(X'X)^{-1}X'X[(X'X)^{-1}]' = \sigma^2(X'X)^{-1}
$$

**Distribución de $\hat\beta$:**

$$
\hat\beta \sim N\left(\beta,\ \sigma^2(X'X)^{-1}\right)
$$

**Distribución del j-ésimo parámetro estimado:**

$$
\hat\beta_j \sim N(\beta_j,\ \sigma^2c_{jj}), \quad j=0,1,\dots,k
$$

**Estimador de $\sigma^2$ (Cuadrado Medio del Error):**

$$
MSE = \frac{\sum_{i=1}^{n}(y_i-\hat y_i)^2}{n-p} = \frac{SSE}{n-p}
$$

**Estimación práctica de la matriz de varianzas-covarianzas:**

$$
\hat V(\hat\beta) = MSE\ (X'X)^{-1}
$$

**Varianza estimada del j-ésimo estimador:**

$$
\hat V(\hat\beta_j) = MSE\ c_{jj}
$$

donde $c_{jj}$ es el j-ésimo elemento de la diagonal de $(X'X)^{-1}$.

## Explicación del modelamiento

- La **insesgadez** de $\hat\beta$ se demuestra escribiendo el estimador como una transformación lineal $\hat\beta$=A y (con $A=(X'X)^{-1}X'$ fija) y aplicando la propiedad $E[Ay]=AE[y]$ vista en la sección de notación matricial; el resultado es exactamente $\beta$, sin importar el tamaño de muestra.
- La **matriz de varianzas-covarianzas** $V(\hat\beta)=\sigma^2(X'X)^{-1}$ se obtiene de forma análoga, aplicando la propiedad $V[Ay]=A\Sigma_yA'$. Su **diagonal principal** contiene las varianzas de cada $\hat\beta_j$, y fuera de la diagonal las covarianzas entre pares de estimadores — esto explica por qué, en presencia de multicolinealidad, estas varianzas pueden inflarse considerablemente.
- Como $\hat\beta$ es una **combinación lineal de $y$**, y $y$ es normal (por supuesto del modelo), $\hat\beta$ hereda una **distribución normal multivariada**, lo cual es la base formal para construir pruebas t e intervalos de confianza sobre cada coeficiente.
- En la práctica $\sigma^2$ es desconocido, así que se reemplaza por su estimador insesgado **MSE** (Cuadrado Medio del Error), obtenido dividiendo la suma de cuadrados de los residuales (SSE) entre los grados de libertad $(n-p)$. Este ajuste por grados de libertad es lo que hace que MSE sea insesgado para $\sigma^2$, corrigiendo el sesgo que tendría un simple promedio de residuales al cuadrado.
- El concepto de **consistencia** (ejemplificado con la varianza muestral dividida entre $n$) ilustra que un estimador puede ser sesgado en muestras pequeñas, pero ese sesgo desaparece asintóticamente cuando $n\to\infty$, algo relevante para entender por qué ciertos estimadores (como los de máxima verosimilitud en modelos no lineales) siguen siendo útiles aunque no sean insesgados.

## En cortas palabras

<aside>
💡

Este tema explica **por qué se puede confiar en los coeficientes estimados por MCO**: en promedio son correctos (insesgados), su variabilidad se puede calcular exactamente, y como siguen una distribución normal conocida, es posible construir intervalos de confianza y pruebas de hipótesis sobre ellos.

</aside>

## Casos de uso y aplicación

- **Construcción de intervalos de confianza para $\beta_j$:** usando $\hat\beta_j$ y su error estándar estimado $\sqrt{MSE\cdot c_{jj}}$.
- **Pruebas de hipótesis sobre coeficientes individuales:** determinar si una variable predictora es estadísticamente significativa.
- **Comparación de modelos o estimadores alternativos:** evaluar si un estimador regularizado (Ridge, Lasso) sacrifica insesgadez a cambio de menor varianza (trade-off sesgo-varianza).
- **Diagnóstico de multicolinealidad:** varianzas infladas en la diagonal de $V(\hat\beta)$ son señal de problemas de colinealidad entre predictoras.
- **Econometría y ciencia de datos aplicada:** cualquier reporte de "coeficiente ± error estándar" se sustenta en estas propiedades.

## Ejemplo

**Nombre script:** `propiedades_estimadores_mco.R`

```r
# -----------------------------------------------------
# propiedades_estimadores_mco.R
# Ejemplo: Verificacion empirica de insesgadez y
# varianza del estimador beta_hat mediante simulacion
# -----------------------------------------------------

set.seed(2024)

# Parametros verdaderos (poblacionales)
beta0_real <- 5
beta1_real <- 2
beta2_real <- -1.5
sigma2_real <- 9  # varianza real de los errores

n <- 30           # tamano de muestra
n_sim <- 2000     # numero de simulaciones (muestras)

# Matriz de diseno fija (misma en todas las simulaciones)
set.seed(1)
X1 <- rnorm(n, 20, 4)
X2 <- rnorm(n, 10, 2)
X <- cbind(1, X1, X2)

# Matriz para guardar los beta_hat de cada simulacion
betas_sim <- matrix(NA, nrow = n_sim, ncol = 3)
colnames(betas_sim) <- c("Intercepto", "X1", "X2")

# --- Simulacion de Monte Carlo ---
set.seed(2024)
for (i in 1:n_sim) {
  errores <- rnorm(n, mean = 0, sd = sqrt(sigma2_real))
  Y <- beta0_real + beta1_real * X1 + beta2_real * X2 + errores

  beta_hat <- solve(t(X) %*% X) %*% t(X) %*% Y
  betas_sim[i, ] <- beta_hat
}

# --- Verificar insesgadez: promedio de beta_hat sobre las simulaciones ---
colMeans(betas_sim)
# Se espera que se aproxime a: c(5, 2, -1.5)

# --- Verificar varianza empirica vs. teorica: V(beta_hat) = sigma^2 (X'X)^-1 ---
var_empirica <- apply(betas_sim, 2, var)
print(var_empirica)

V_teorica <- sigma2_real * solve(t(X) %*% X)
print(diag(V_teorica))

# --- Comparacion con un ajuste real via lm() y su MSE ---
Y_ejemplo <- beta0_real + beta1_real * X1 + beta2_real * X2 + rnorm(n, 0, sqrt(sigma2_real))
datos <- data.frame(Y = Y_ejemplo, X1, X2)
modelo <- lm(Y ~ X1 + X2, data = datos)

MSE <- sum(residuals(modelo)^2) / modelo$df.residual
V_beta_estimada <- MSE * solve(t(X) %*% X)
print(sqrt(diag(V_beta_estimada)))  # errores estandar estimados
summary(modelo)$coefficients[, "Std. Error"]  # deben coincidir
```

**Interpretación esperada:** al promediar `beta_hat` sobre miles de simulaciones (`colMeans(betas_sim)`), el resultado debe acercarse mucho a los parámetros verdaderos ($5, 2, -1.5$), confirmando la **insesgadez**. La varianza empírica de cada columna debe aproximarse a la varianza teórica $\sigma^2(X'X)^{-1}$, confirmando la fórmula de $V(\hat\beta)$. Finalmente, los errores estándar calculados manualmente con `MSE` deben coincidir con los que reporta `summary(modelo)`.

!image.png

!image.png

---
