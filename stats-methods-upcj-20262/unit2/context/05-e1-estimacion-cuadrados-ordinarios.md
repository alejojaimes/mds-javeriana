# 05 · E1. Estimación Cuadrados Ordinarios

**Curso:** Modelos Estadísticos para la toma de decisiones
**Unidad:** 2 — Modelo de Regresión Lineal Múltiple
**Fuente original:** sección `E1` de `full_context.md`

---

## Descripción corta

El método de Mínimos Cuadrados Ordinarios (MCO) tiene como objetivo estimar los parámetros ($\beta_i$) del modelo de regresión lineal múltiple mediante un problema de optimización: minimizar la suma de cuadrados de los errores. Aunque es un método matemático de optimización, como los datos provienen de una muestra y el modelo incorpora un término de error $\varepsilon_i$ con propiedades estadísticas ($\varepsilon_i \sim iid\ N(0,\sigma^2)$), es posible realizar inferencia (intervalos de confianza, pruebas de hipótesis) sobre los estimadores obtenidos. El modelo, expresado matricialmente como $y = X\beta + \varepsilon$, conforma un sistema de $n$ ecuaciones con $p=(k+1)$ incógnitas. Los supuestos sobre los errores implican que, en forma matricial, el vector $\varepsilon$ es un vector aleatorio normal $n$-variado con esperanza $\mathbf{0}$ y matriz de varianzas-covarianzas $\sigma^2 I_n$; en consecuencia, el vector $y$ tiene esperanza $X\beta$ y la misma matriz de varianzas-covarianzas que $\varepsilon$. La estimación por MCO consiste en encontrar el vector $\hat\beta$ que minimiza la función $S(\beta)=\varepsilon'\varepsilon$, lo cual se resuelve derivando esta función respecto a $\beta$ e igualando a cero, obteniendo las **ecuaciones normales** $X'X\hat\beta = X'y$ y, de allí, el estimador $\hat\beta = (X'X)^{-1}X'y$, que produce finalmente la ecuación de regresión ajustada.

## Modelamiento matemático

**Modelo (forma escalar):**

$$
Y_i = \beta_0 + \beta_1 X_{i1} + \beta_2 X_{i2} + \cdots + \beta_k X_{ik} + \varepsilon_i, \quad i = 1, \dots, n
$$

**Forma matricial del modelo:**

$$
y = X\beta + \varepsilon
$$

**Supuestos sobre los errores:**

$$
\varepsilon_i \overset{iid}{\sim} N(0, \sigma^2), \quad i = 1, 2, \dots, n
$$

$$
E(\varepsilon) = \mathbf{0}, \qquad V(\varepsilon) = \sigma^2 I_n
$$

**Función objetivo a minimizar (suma de cuadrados del error):**

$$
S(\beta) = \sum_{i=1}^{n} \varepsilon_i^2 = \sum_{i=1}^{n}\left(Y_i - \beta_0 - \beta_1 X_{i1} - \cdots - \beta_k X_{ik}\right)^2
$$

**Forma matricial de la función objetivo:**

$$
S(\beta) = \varepsilon'\varepsilon = (y-X\beta)'(y-X\beta) = y'y - 2\beta'X'y + \beta'X'X\beta
$$

**Condición de primer orden (derivada igual a cero):**

$$
\frac{dS(\beta)}{d\beta}\bigg|_{\beta=\hat\beta} = 0 \iff -2X'y + 2X'X\hat\beta = 0
$$

**Ecuaciones normales de MCO:**

$$
X'X\hat\beta = X'y
$$

**Estimador de MCO:**

$$
\hat\beta = (X'X)^{-1}X'y
$$

**Ecuación de regresión ajustada:**

$$
\hat{Y}_i = \hat\beta_0 + \hat\beta_1 x_1 + \hat\beta_2 x_2 + \cdots + \hat\beta_k x_k = x_i\hat\beta
$$

## Explicación del modelamiento

- El problema de MCO consiste en encontrar el vector $\hat\beta$ que hace que la **suma de cuadrados de los residuales** $S(\beta)$ sea la menor posible; geométricamente, esto equivale a encontrar el hiperplano que mejor se ajusta a la nube de puntos.
- Al expresar $S(\beta)$ como producto matricial $\varepsilon'\varepsilon$, se puede **derivar respecto al vector $\beta$** usando las reglas de derivadas matriciales vistas en la sección de álgebra lineal ($\partial(x'Ax)/\partial x = 2Ax$ si $A$ es simétrica), lo que simplifica enormemente el proceso frente a derivar cada ecuación por separado.
- Igualar la derivada a cero produce las **ecuaciones normales** $X'X\hat\beta=X'y$, un sistema lineal cuya solución requiere que $X'X$ sea **invertible** (no singular), es decir, que no exista multicolinealidad perfecta entre las predictoras.
- El estimador resultante, $\hat\beta=(X'X)^{-1}X'y$, es una **combinación lineal de las observaciones $y$**, lo cual es clave para deducir después sus propiedades distribucionales (esperanza, varianza) usando las propiedades de transformaciones lineales de vectores aleatorios vistas anteriormente.
- Como $\varepsilon$ (y por tanto $y$) se asume normal, $\hat\beta$ hereda una distribución normal multivariada, lo que habilita toda la inferencia estadística posterior (pruebas t, F, intervalos de confianza).

## En cortas palabras

<aside>
💡

MCO es el método que permite **calcular los coeficientes del modelo de regresión** encontrando los valores que hacen que la línea (o hiperplano) se ajuste lo mejor posible a los datos, minimizando el error total al cuadrado, usando álgebra matricial para resolverlo de forma general sin importar cuántas variables tenga el modelo.

</aside>

## Casos de uso y aplicación

- **Base de cualquier modelo de regresión lineal:** desde modelos simples hasta modelos múltiples complejos con decenas de predictoras.
- **Econometría:** estimación de modelos de demanda, oferta, elasticidades de precio.
- **Machine Learning:** MCO es la base conceptual de modelos de regresión lineal usados como benchmark o baseline.
- **Control de calidad e ingeniería:** ajuste de modelos predictivos de procesos industriales.
- **Finanzas:** estimación de modelos de factores (ej. CAPM) donde $\hat\beta$ tiene interpretación económica directa (beta de mercado).

## Ejemplo

**Nombre script:** `estimacion_mco_manual.R`

```r
# -----------------------------------------------------
# estimacion_mco_manual.R
# Ejemplo: Estimacion de beta_hat por MCO paso a paso
# comparando calculo manual vs. lm()
# -----------------------------------------------------

set.seed(7)

# Simular datos: variable respuesta y 2 predictoras
n <- 40
X1 <- rnorm(n, mean = 30, sd = 5)
X2 <- rnorm(n, mean = 15, sd = 3)
Y  <- 8 + 2.5 * X1 - 1.3 * X2 + rnorm(n, 0, 4)

# Construir matriz de diseno X (con columna de 1's para el intercepto)
X <- cbind(1, X1, X2)
colnames(X) <- c("Intercepto", "X1", "X2")
Y <- matrix(Y, ncol = 1)

# --- Paso 1: Calcular X'X y verificar que sea invertible ---
XtX <- t(X) %*% X
det(XtX)  # debe ser distinto de cero

# --- Paso 2: Resolver las ecuaciones normales: X'X beta = X'y ---
Xty <- t(X) %*% Y

# --- Paso 3: Estimador de MCO: beta_hat = (X'X)^-1 X'y ---
beta_hat <- solve(XtX) %*% Xty
print(beta_hat)

# --- Paso 4: Calcular los valores ajustados Y_hat = X %*% beta_hat ---
Y_hat <- X %*% beta_hat

# --- Paso 5: Calcular la suma de cuadrados del error S(beta) ---
residuales <- Y - Y_hat
SCE <- t(residuales) %*% residuales
print(SCE)

# --- Verificacion con la funcion lm() ---
datos <- data.frame(Y = as.vector(Y), X1, X2)
modelo <- lm(Y ~ X1 + X2, data = datos)
coef(modelo)
sum(residuals(modelo)^2)  # debe coincidir con SCE
```

**Interpretación esperada:** el vector `beta_hat` calculado manualmente al resolver las ecuaciones normales debe coincidir con los coeficientes de `lm()`, y la suma de cuadrados de residuales (`SCE`) calculada manualmente debe ser igual a `sum(residuals(modelo)^2)`, confirmando que MCO minimiza efectivamente $S(\beta)$.

!image.png

!image.png

---
