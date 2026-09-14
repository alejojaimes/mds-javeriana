# 03 · C3. Álgebra Lineal para MCO - Vectores, Matrices y Formas Cuadráticas

**Curso:** Modelos Estadísticos para la toma de decisiones
**Unidad:** 2 — Modelo de Regresión Lineal Múltiple
**Fuente original:** sección `C3` de `full_context.md`

---

## Descripción corta

Este bloque revisa los conceptos fundamentales de álgebra lineal (vectores y matrices) necesarios para entender la estimación por Mínimos Cuadrados Ordinarios (MCO) y la inferencia estadística bajo el enfoque matricial en regresión. Un **vector** es un arreglo de números con dimensión, magnitud y dirección, sobre el cual se definen operaciones como suma, producto escalar y producto punto; un conjunto de vectores es **linealmente independiente** si ninguno se puede expresar como combinación lineal de los demás. Una **matriz** es un arreglo de números organizado en filas y columnas, usado para representar sistemas de ecuaciones y transformaciones lineales. Se destacan tipos especiales: la **matriz cuadrada** (igual número de filas y columnas), la **matriz singular** (determinante cero, sin inversa), la **matriz identidad** (neutro multiplicativo), la **matriz transpuesta** (intercambio de filas por columnas) y la **matriz inversa** (existe solo si el determinante es distinto de cero). También se presentan propiedades clave como la traspuesta de un producto, matrices simétricas e idempotentes, formas cuadráticas y matrices definidas/semidefinidas positivas, así como derivadas vectoriales y matriciales. Finalmente, se revisan resultados distribucionales para vectores aleatorios normales multivariados, que permiten establecer que ciertas formas cuadráticas siguen una distribución chi-cuadrado (posiblemente no central) y determinar condiciones de independencia entre formas cuadráticas y lineales. Estos resultados son la base teórica para deducir los estimadores de MCO y sus propiedades distribucionales.

## Modelamiento matemático

**Vector y dimensión:**

$$
x = [x_1, x_2, \dots, x_n], \quad \dim(x) = 1 \times n
$$

**Producto punto entre dos vectores:**

$$
u \cdot v = [u_1v_1 + u_2v_2 + \cdots + u_nv_n]
$$

**Matriz inversa (existe si $\det(A) \neq 0$):**

$A \cdot A^{-1} = I$

**Transpuesta de un producto:**

$(BA)' = A'B'$

**Matriz simétrica:** $A' = A$  |   **Matriz idempotente:** $AA = A$

**Forma cuadrática:**

$$
x'Ax = \sum_{i=1}^{n}\sum_{j=1}^{n} a_{ij}x_ix_j
$$

**Matriz definida positiva:** $x'Ax > 0,\ \forall x$   |   **Semidefinida positiva:** $x'Ax \geq 0,\ \forall x$

**Derivadas vectoriales/matriciales:**

$$
\frac{\partial(a'x)}{\partial x} = a, \qquad \frac{\partial(x'x)}{\partial x} = 2x, \qquad \frac{\partial(x'Ax)}{\partial x} = Ax + A'x \ \left(= 2Ax \text{ si } A \text{ simétrica}\right)
$$

**Resultado distribucional (forma cuadrática de un vector normal multivariado):**

Si $y \sim N_n(\mu_y, \Sigma_y)$ y $U = y'Ay$, con $A\Sigma_y$ idempotente de rango $p$:

$$
U \sim \chi^2_{p,\lambda}, \quad \lambda = \mu_y' A \mu_y
$$

**Independencia entre formas cuadráticas:** $U = y'Ay$ y $V = y'By$ son independientes si:

$$
A\Sigma_y B = 0
$$

## Explicación del modelamiento

- Los **vectores** y **matrices** son la estructura que permite representar de forma compacta el modelo de regresión múltiple ($Y = X\beta + \varepsilon$) y resolverlo mediante operaciones algebraicas.
- La **matriz inversa** es clave porque el estimador de MCO se calcula como $\hat\beta = (X'X)^{-1}X'Y$; si $X'X$ es singular (columnas de $X$ linealmente dependientes = multicolinealidad perfecta), no existe solución.
- Las **formas cuadráticas** ($x'Ax$) son la base para construir sumas de cuadrados (SCE, SCR, SCT) en regresión, y su condición de ser matrices **idempotentes** determina que sigan una distribución **chi-cuadrado**, esencial para las pruebas F y t en inferencia.
- Las propiedades de **matrices simétricas e idempotentes** ($AA=A$, y si $A$ es simétrica idempotente entonces $I-A$ también lo es) explican por qué la suma de cuadrados de residuales y de regresión se distribuyen independientemente como chi-cuadrado, sustentando la prueba F global del modelo.
- Los **resultados distribucionales** muestran bajo qué condiciones dos formas cuadráticas (o una forma cuadrática y una lineal) son estadísticamente independientes, lo cual es la base teórica que permite separar la variabilidad explicada de la no explicada en el análisis de varianza (ANOVA) de la regresión.

## En cortas palabras

<aside>
💡

Este marco de álgebra lineal es el **lenguaje matemático** que permite escribir, resolver y hacer inferencia sobre el modelo de regresión de forma compacta y general (para cualquier número de variables), siendo la base formal que sustenta el cálculo de $\hat\beta$, las pruebas de hipótesis y la distribución de los estadísticos usados en regresión.

</aside>

## Casos de uso y aplicación

- **Estimación de parámetros por MCO:** cálculo matricial de $\hat\beta = (X'X)^{-1}X'Y$.
- **Construcción de tablas ANOVA en regresión:** las sumas de cuadrados se expresan como formas cuadráticas idempotentes.
- **Diagnóstico de multicolinealidad:** verificar si $X'X$ es singular (no invertible).
- **Machine Learning / Álgebra computacional:** operaciones matriciales son la base de modelos como PCA, redes neuronales y optimización.
- **Econometría avanzada:** pruebas de hipótesis conjuntas (test F, test de Wald) que dependen de propiedades distribucionales de formas cuadráticas.

## Ejemplo

**Nombre script:** `algebra_lineal_mco.R`

```r
# -----------------------------------------------------
# algebra_lineal_mco.R
# Ejemplo: Operaciones de algebra lineal aplicadas a MCO
# -----------------------------------------------------

# Definicion de una matriz de diseno X (intercepto + 2 predictoras)
X <- matrix(c(1, 2, 5,
              1, 3, 4,
              1, 4, 6,
              1, 5, 5,
              1, 6, 7), ncol = 3, byrow = TRUE)
colnames(X) <- c("Intercepto", "X1", "X2")

# Vector de respuesta Y
Y <- c(10, 12, 15, 17, 20)

# --- Operaciones basicas de algebra lineal ---

# Transpuesta de X
Xt <- t(X)

# Producto X'X
XtX <- t(X) %*% X
print(XtX)

# Determinante (verifica si es singular)
det(XtX)

# Matriz inversa de X'X (requiere determinante != 0)
XtX_inv <- solve(XtX)
print(XtX_inv)

# Estimacion de beta por MCO: beta_hat = (X'X)^-1 X'Y
beta_hat <- XtX_inv %*% t(X) %*% Y
print(beta_hat)

# Verificacion con la funcion lm()
datos <- data.frame(Y, X1 = X[,2], X2 = X[,3])
modelo <- lm(Y ~ X1 + X2, data = datos)
coef(modelo)

# --- Matriz sombrero (hat matrix), es idempotente y simetrica ---
H <- X %*% XtX_inv %*% t(X)

# Verificar idempotencia: H %*% H debe ser igual a H
all.equal(H %*% H, H)

# Verificar simetria: t(H) debe ser igual a H
all.equal(t(H), H)

# Forma cuadratica: Suma de Cuadrados de Residuales (SCE)
I <- diag(nrow(X))
SCE <- t(Y) %*% (I - H) %*% Y
print(SCE)
```

**Interpretación esperada:** el vector `beta_hat` calculado manualmente vía álgebra matricial debe coincidir exactamente con los coeficientes obtenidos por `lm()`, ilustrando cómo la estimación de MCO se construye a partir de las operaciones matriciales revisadas (transpuesta, inversa, producto matricial). Además, se comprueba que la matriz sombrero $H$ es simétrica e idempotente, propiedad usada para derivar la distribución de las sumas de cuadrados en la inferencia del modelo.:

!image.png

!image.png

## Verificación de resultados

**1. Matriz $X'X$ y su determinante**

$\det(X'X) = 135 \neq 0$

Como el determinante es distinto de cero, la matriz **no es singular** y por tanto **sí tiene inversa** — condición necesaria para que exista solución única de MCO.

**2. Estimación de $\hat\beta$ por álgebra matricial vs. `lm()`**

|  | Intercepto | X1 | X2 |
| --- | --- | --- | --- |
| Manual (matricial) | 3.6667 | 2.3333 | 0.3333 |
| `lm()` | 3.6667 | 2.3333 | 0.3333 |

Los resultados son **idénticos**, confirmando que $\hat\beta = (X'X)^{-1}X'Y$ es exactamente lo que calcula `lm()` internamente.

**3. Matriz sombrero (Hat Matrix) $H$**

```
all.equal(H %*% H, H)  → TRUE   (idempotente: HH = H)
all.equal(t(H), H)     → TRUE   (simétrica: H' = H)
```

Esto confirma en la práctica las propiedades teóricas revisadas en la sección de álgebra lineal (matrices simétricas e idempotentes), fundamentales para que las formas cuadráticas de los residuales sigan una distribución chi-cuadrado.

**4. Suma de Cuadrados de Residuales (SCE)**

$$
SCE = Y'(I-H)Y \approx 4.34 \times 10^{-12} \approx 0
$$

Este valor es prácticamente cero (solo error numérico de punto flotante), lo cual tiene sentido: los datos que definiste (`Y`, `X1`, `X2`) fueron construidos de forma que siguen **exactamente** una relación lineal perfecta con esos coeficientes, por lo que el modelo ajusta los 5 puntos sin ningún residual. Es un buen ejemplo pedagógico de que $\hat\beta$ es la solución exacta, pero en datos reales con ruido, $SCE > 0$.

## Conclusión

El ejercicio demuestra de forma práctica que:

1. La estimación por MCO ($\hat\beta = (X'X)^{-1}X'Y$) es matemáticamente equivalente a lo que hace `lm()`.
2. La matriz sombrero $H$ cumple las propiedades de idempotencia y simetría que sustentan la inferencia estadística (distribución chi-cuadrado de las sumas de cuadrados).
3. Con datos sin ruido, el ajuste es perfecto (SCE ≈ 0); con datos reales, SCE > 0 y representa la variabilidad no explicada por el modelo.

---
