# 04 · C4. Notación Matricial del MRLM

**Curso:** Modelos Estadísticos para la toma de decisiones
**Unidad:** 2 — Modelo de Regresión Lineal Múltiple
**Fuente original:** sección `C4` de `full_context.md`

---

## Descripción corta

El álgebra lineal permite expresar de forma compacta y general el sistema de n ecuaciones con k incógnitas que conforma el MRLM. En lugar de escribir cada ecuación individual $y_i = \beta_0 + \beta_1x_{i1} + \cdots + \beta_kx_{ik} + \varepsilon_i$, el modelo se representa matricialmente como $Y = X\beta + \varepsilon$, donde $Y$ es el vector de la variable dependiente, $X$ es la matriz de diseño con las variables independientes, $\beta$ es el vector de parámetros y $\varepsilon$ es el vector de errores. Esta notación facilita el desarrollo de pruebas y demostraciones estadísticas. A partir de aquí se introducen los **vectores aleatorios**: dado un conjunto de variables aleatorias $y_1,\dots,y_n$ con medias y varianzas propias, se definen el **vector de medias** $\mu_y$ y la **matriz de varianzas-covarianzas** $\Sigma_y$, la cual es cuadrada, simétrica, con las varianzas en la diagonal principal y las covarianzas fuera de ella. Finalmente, se presentan las propiedades de la esperanza y varianza de transformaciones lineales de vectores aleatorios ($Ay+b$), que generalizan al caso multivariado las propiedades ya conocidas del caso univariado (esperanza de una constante, varianza de una constante nula, varianza de una transformación lineal como forma cuadrática de $\Sigma_y$). Estas propiedades son la base para derivar la distribución del estimador $\hat\beta$ y su matriz de varianzas-covarianzas en MCO.

## Modelamiento matemático

**Sistema de ecuaciones del MRLM:**

$$
y_i = \beta_0 + \beta_1x_{i1} + \beta_2x_{i2} + \cdots + \beta_kx_{ik} + \varepsilon_i, \quad i=1,\dots,n
$$

**Forma matricial compacta:**

$$
Y = X\beta + \varepsilon
$$

$$
   \begin{bmatrix} Y_1 \\ Y_2 \\ \vdots \\ Y_n \end{bmatrix} = \begin{bmatrix} 1 & X_{11} & X_{12} & \cdots & X_{1k} \\ 1 & X_{21} & X_{22} & \cdots & X_{2k} \\ \vdots & \vdots & \vdots & \cdots & \vdots \\ 1 & X_{n1} & X_{n2} & \cdots & X_{nk} \end{bmatrix} \begin{bmatrix} \beta_0 \\ \beta_1 \\ \vdots \\ \beta_k \end{bmatrix} + \begin{bmatrix} \varepsilon_1 \\ \varepsilon_2 \\ \vdots \\ \varepsilon_n \end{bmatrix}
$$

Donde $Y$ es $n\times1$, $X$ es $n\times(k+1)$, $\beta$ es $(k+1)\times1$ y $\varepsilon$ es $n\times1$.

**Vector de medias y matriz de varianzas-covarianzas:**

$$
y = [y_1, y_2, \dots, y_n]', \qquad \mu_y = E[y] = [\mu_1,\dots,\mu_n]'
$$

$$
\Sigma_y = V(y) = \begin{bmatrix} \sigma_1^2 & \sigma_{12} & \cdots & \sigma_{1n} \\ \sigma_{12} & \sigma_2^2 & \cdots & \sigma_{2n} \\ \vdots & \vdots & \ddots & \vdots \\ \sigma_{1n} & \sigma_{2n} & \cdots & \sigma_n^2 \end{bmatrix}
$$

**Propiedades de esperanza y varianza de transformaciones lineales** (con $A$ matriz $m\times n$ y $b$ vector $m\times1$ de constantes):

$$
E[Ay] = A\mu_y \qquad E[Ay+b] = A\mu_y + b
$$

$$
V[Ay] = A\Sigma_yA' \qquad V[Ay+b] = A\Sigma_yA'
$$

## Explicación del modelamiento

- La notación $Y=X\beta+\varepsilon$ **generaliza** el sistema de n ecuaciones individuales en una sola expresión matricial, independientemente de cuántas observaciones ($n$) o variables predictoras ($k$) tenga el modelo.
- La **columna de unos** en $X$ corresponde al intercepto $\beta_0$, presente en todas las observaciones.
- La matriz $\Sigma_y$ resume toda la estructura de dependencia entre las variables: su **diagonal principal** contiene las varianzas individuales ($\sigma_i^2$) y los elementos **fuera de la diagonal** contienen las covarianzas entre pares de variables ($\sigma_{ij}=\sigma_{ji}$), por lo que $\Sigma_y$ siempre es simétrica.
- Las propiedades de $E[Ay+b]$ y $V[Ay+b]$ son la **generalización matricial** de las reglas univariadas conocidas (la esperanza de una constante es la constante misma, la varianza de una constante es cero, la varianza de una transformación lineal se escala por el cuadrado del coeficiente). En el caso matricial, "escalar al cuadrado" se traduce en la forma cuadrática $A\Sigma_yA'$
- Estas propiedades son la **herramienta central** para deducir que $\hat\beta=(X'X)^{-1}X'Y$ es un vector aleatorio, calcular su esperanza (insesgadez) y su matriz de varianzas-covarianzas $V(\hat\beta)=\sigma^2(X'X)^{-1}$.

## En cortas palabras

<aside>
💡

Esta notación permite **escribir y manipular el modelo de regresión múltiple de forma compacta usando matrices**, sin importar cuántas variables u observaciones tenga, y sienta las bases para calcular matemáticamente la esperanza y la variabilidad del estimador $\hat\beta$.

</aside>

## Casos de uso y aplicación

- **Estimación de $\hat\beta$ por MCO:** toda la deducción de $\hat\beta=(X'X)^{-1}X'Y$ parte de esta notación matricial.
- **Cálculo de la matriz de varianzas-covarianzas de $\hat\beta$:** necesaria para construir errores estándar, intervalos de confianza y pruebas de hipótesis sobre los coeficientes.
- **Modelos multivariados:** análisis donde se requiere estudiar simultáneamente varias variables respuesta correlacionadas.
- **Optimización de portafolios (finanzas):** la matriz de varianzas-covarianzas es central para calcular riesgo y diversificación.
- **Series de tiempo y econometría:** uso de $\Sigma_y$ para modelar la estructura de correlación temporal entre observaciones.

## Ejemplo

**Nombre script:** `notacion_matricial_mrlm.R`

```r
# -----------------------------------------------------
# notacion_matricial_mrlm.R
# Ejemplo: Notacion matricial Y = X*beta + epsilon
# y matriz de varianzas-covarianzas
# -----------------------------------------------------

set.seed(42)

# Simular datos: 1 variable respuesta y 2 predictoras
n <- 8
X1 <- round(rnorm(n, 50, 10), 1)
X2 <- round(rnorm(n, 20, 5), 1)
Y  <- 5 + 1.2 * X1 + 0.8 * X2 + rnorm(n, 0, 3)

# Construir la matriz de diseno X (incluye columna de 1's para el intercepto)
X <- cbind(Intercepto = 1, X1 = X1, X2 = X2)
print(X)

# Vector Y
Y <- matrix(Y, ncol = 1)

# Estimacion matricial de beta: beta_hat = (X'X)^-1 X'Y
beta_hat <- solve(t(X) %*% X) %*% t(X) %*% Y
print(beta_hat)

# --- Matriz de varianzas-covarianzas de Y (ejemplo con 3 variables) ---
datos_multivar <- data.frame(
  y1 = rnorm(30, 10, 2),
  y2 = rnorm(30, 15, 3),
  y3 = rnorm(30, 8, 1.5)
)

# Matriz Sigma_y: varianzas en diagonal, covarianzas fuera
Sigma_y <- cov(datos_multivar)
print(round(Sigma_y, 3))

# Verificar que es simetrica
all.equal(Sigma_y, t(Sigma_y))

# --- Propiedad V[Ay] = A Sigma_y A' ---
A <- matrix(c(1, 0.5, -1,
              0, 1, 2), nrow = 2, byrow = TRUE)

V_Ay <- A %*% Sigma_y %*% t(A)
print(V_Ay)
```

**Interpretación esperada:** el vector `beta_hat` calculado manualmente reproduce la estimación de MCO usando directamente la fórmula matricial $\hat\beta=(X'X)^{-1}X'Y$. La matriz `Sigma_y` es simétrica y contiene las varianzas de cada variable en la diagonal y las covarianzas fuera de ella, ilustrando la propiedad $V[Ay]=A\Sigma_yA'$ al transformar linealmente el vector aleatorio original.

!image.png

!image.png

### 1. Estimación de $\hat\beta$ (script `notacion_matricial_mrlm.R`)

| Parámetro | Valor verdadero (simulado) | $\hat\beta$ estimado |
| --- | --- | --- |
| Intercepto | 5 | -11.45 |
| X1 | 1.2 | 1.41 |
| X2 | 0.8 | 0.94 |

Los coeficientes estimados **se alejan bastante** de los valores verdaderos usados para simular los datos (especialmente el intercepto). Esto es esperable y no es un error: con solo **n = 8 observaciones** y ruido aleatorio (`rnorm(n, 0, 3)`), la estimación tiene mucha varianza. Es un buen ejemplo práctico de por qué **el tamaño de muestra importa** — con muestras pequeñas, $\hat\beta$ puede diferir sustancialmente de los parámetros poblacionales reales, aunque siga siendo insesgado "en promedio" (sobre muchas repeticiones).

### 2. Matriz de varianzas-covarianzas $\Sigma_y$

```
      y1      y2      y3
y1  4.157  -1.185  -0.147
y2 -1.185   7.656  -1.044
y3 -0.147  -1.044   1.697
```

- **Diagonal:** varianzas de cada variable (4.157, 7.656, 1.697).
- **Fuera de la diagonal:** covarianzas entre pares (ej. $\sigma_{y1,y2}=-1.185$, relación inversa débil-moderada entre y1 y y2).
- `all.equal(Sigma_y, t(Sigma_y)) → TRUE`: **confirma la simetría** de la matriz, tal como establece la teoría ($\sigma_{ij}=\sigma_{ji}$).

### 3. Propiedad $V[Ay] = A\Sigma_yA'$

```
V_Ay:
          [,1]       [,2]
[1,]  7.919788  -1.044284
[2,] -1.044284  10.267786
```

Esto confirma en la práctica la propiedad teórica revisada: al transformar linealmente el vector aleatorio $y$ mediante la matriz $A$ (2×3), la nueva varianza resultante ($V[Ay]$) es una matriz **2×2**, calculada exactamente como la forma cuadrática $A\Sigma_yA'$. Nota que también es simétrica, como debe ser toda matriz de varianzas-covarianzas.

---
