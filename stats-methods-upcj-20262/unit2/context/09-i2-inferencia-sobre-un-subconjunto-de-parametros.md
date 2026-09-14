# 09 · I2. Inferencia sobre un subconjunto de parámetros

**Curso:** Modelos Estadísticos para la toma de decisiones
**Unidad:** 2 — Modelo de Regresión Lineal Múltiple
**Fuente original:** sección `I2` de `full_context.md`

---

## Descripción corta

Cuando se desea probar simultáneamente la significancia de dos o más coeficientes de regresión (un subconjunto $A$), en presencia de otros coeficientes ya incluidos en el modelo (subconjunto $B$), se recurre a las **sumas de cuadrados extra** ($SS_{extra}$), que miden la reducción marginal en la $SSE$ (o el incremento marginal en la $SSR$) producida por el subconjunto $A$, dado que $B$ ya está presente en el modelo. Esta lógica compara un **modelo completo** (con todos los coeficientes) contra un **modelo reducido** (que resulta de aplicar $H_0$, eliminando los coeficientes de $A$), y el estadístico de prueba $F_0$ es la razón entre el cuadrado medio extra y el $MSE$ del modelo completo, distribuido como una $F$ bajo $H_0$. Como caso particular, la prueba de significancia de un coeficiente individual ($H_0:\beta_j=0$) usando $SS_{extra}$ resulta equivalente a la prueba t ya conocida, cumpliéndose que $F_{j,0}=T_{j,0}^2$. De forma más general, se puede formular la **prueba de hipótesis lineal general** $H_0:L\beta=0$, donde $L$ es una matriz de constantes $m\times p$ con $r\leq m$ filas linealmente independientes, que permite expresar y probar simultáneamente sistemas de restricciones lineales sobre los parámetros (igualdad entre coeficientes, combinaciones lineales, etc.), no solo si son cero. Esta formulación es la más general de todas: las pruebas de significancia individual, de subconjuntos, y la prueba de significancia global de la regresión son casos particulares de ella.

## Modelamiento matemático

**Suma de cuadrados extra del subconjunto A dado B:**

SSR(A|B) = SSR(A\cup B) - SSR(B) = SSE(B) - SSE(A\cup B)

**Ejemplo con un solo coeficiente:**

SSR(\beta_1|\beta_0,\beta_2,\beta_3) = SSR(\beta_0,\beta_1,\beta_2,\beta_3) - SSR(\beta_0,\beta_2,\beta_3) = SSE(\beta_0,\beta_2,\beta_3) - SSE(\beta_0,\beta_1,\beta_2,\beta_3)

**Prueba conjunta de un subconjunto de coeficientes:**

H_0: \beta_1=\beta_2=\beta_5=0 \quad \text{vs} \quad H_1: \text{algún } \beta_j\neq 0,\ j=1,2,5

**Grados de libertad de la SSextra:**

g.l.*{SSR(\beta_1,\beta_2,\beta_5|\beta_0,\beta_3,\beta_4)} = g.l.*{SSR(FM)} - g.l._{SSR(RM)}

**Cuadrado medio extra:**

MSR(\beta_1,\beta_2,\beta_5|\beta_0,\beta_3,\beta_4) = \frac{SSR(\beta_1,\beta_2,\beta_5|\beta_0,\beta_3,\beta_4)}{3}

**Estadístico de prueba general (SSextra):**

F_0 = \frac{MSR(A|B)}{MSE(\text{modelo completo})} = \frac{SSR(A|B)/r}{MSE}

**Criterio de rechazo:**

F_0 > f_{\alpha, r, n-p}

**Caso particular — significancia de un coeficiente individual vía SSextra:**

F_{j,0} = \frac{SSR(\beta_j|\beta_0,\dots,\beta_{j-1},\beta_{j+1},\dots,\beta_k)}{MSE}

**Equivalencia con la prueba t:**

F_{j,0} = T_{j,0}^2

**Prueba de hipótesis lineal general:**

H_0: L\beta = 0 \quad \text{vs} \quad H_1: L\beta \neq 0

**Suma de cuadrados debida a la hipótesis (SSH):**

SSH = SSE(RM) - SSE(FM) = SSR(FM) - SSR(RM)

**Grados de libertad de SSH (r = filas linealmente independientes de L):**

r = g.l.*{SSE(RM)} - g.l.*{SSE(FM)} = g.l.*{SSR(FM)} - g.l.*{SSR(RM)}

**Cuadrado medio debido a la hipótesis:**

MSH = \frac{SSH}{r}

**Estadístico de prueba de la hipótesis lineal general:**

F_0 = \frac{MSH}{MSE(\text{modelo completo})} = \frac{SSH/r}{MSE}

**Distribución bajo H0:**

F_0 \sim f_{r,\ n-p}

**Ejemplo de matriz L para H0: β1=β2, β3=β4 (con k=4):**

L = \begin{bmatrix} 0 & 1 & -1 & 0 & 0 \ 0 & 0 & 0 & 1 & -1 \end{bmatrix}, \qquad L\beta = \begin{bmatrix} 0 \ 0 \end{bmatrix}

**Caso general con vector de constantes arbitrario:**

H_0: L\beta = c \quad \text{vs} \quad H_1: L\beta \neq c

## Explicación del modelamiento

- La idea central es comparar dos modelos anidados: uno **completo** (FM, con todos los coeficientes) y uno **reducido** (RM, resultante de imponer las restricciones de $H_0$). La diferencia en su capacidad explicativa (medida por $SSR$ o $SSE$) es lo que se atribuye al subconjunto de coeficientes que se está probando.
- La **SSextra** cuantifica exactamente cuánto "aporta" un subconjunto de variables al modelo, controlando por las variables que ya están presentes — esto es clave porque el aporte de una variable puede cambiar dependiendo de qué otras variables ya estén en el modelo (por eso siempre se especifica "dado B").
- El estadístico $F_0$ siempre usa en el **denominador el MSE del modelo completo** (nunca del reducido), porque es el estimador más confiable de $\sigma^2$ disponible bajo el modelo más general.
- La equivalencia $F_{j,0}=T_{j,0}^2$ muestra que la prueba t para un coeficiente individual **no es un procedimiento distinto**, sino un caso particular de la lógica de comparación de modelos anidados.
- La **matriz L** en la hipótesis lineal general es la herramienta que generaliza todo: cada fila de $L\beta=0$ representa una restricción lineal (puede ser "$\beta_j=0$", "$\beta_1=\beta_2$", o combinaciones más complejas), y el número de filas linealmente independientes ($r$) determina los grados de libertad de la prueba.
- Este marco es **completamente general**: la prueba de significancia individual, la prueba de un subconjunto, y la prueba de significancia global del modelo (donde $RM: Y=\beta_0+\varepsilon$) son todos casos particulares de $H_0:L\beta=0$, cambiando solamente la forma de $L$.

## En cortas palabras

Este tema enseña **cómo comprobar si un grupo de variables (no solo una) aporta información significativa al modelo**, comparando un modelo completo contra una versión reducida sin esas variables, y generaliza esa lógica a cualquier tipo de restricción lineal sobre los coeficientes (como probar si dos efectos son iguales entre sí).

## Casos de uso y aplicación

- **Selección de variables por bloques:** probar si un grupo de variables categóricas (dummies) es conjuntamente significativo.
- **Comparación de modelos anidados:** decidir si simplificar un modelo eliminando varias variables a la vez es estadísticamente justificable.
- **Pruebas de igualdad de efectos:** verificar si dos variables predictoras tienen el mismo efecto sobre la respuesta ($\beta_1=\beta_2$), útil en estudios comparativos (ej. dos regiones, dos tratamientos).
- **Prueba de significancia global del modelo:** caso particular donde se prueba si todas las pendientes son cero simultáneamente (ANOVA de regresión).
- **Econometría y estudios experimentales:** contrastar restricciones teóricas derivadas de un modelo económico o experimental (ej. rendimientos constantes a escala, suma de elasticidades igual a 1).

## Ejemplo

**Nombre script:** `ssextra_hipotesis_lineal.R`

```r
# -----------------------------------------------------
# ssextra_hipotesis_lineal.R
# Ejemplo: Prueba de un subconjunto de coeficientes
# via SSextra y prueba de hipotesis lineal general
# -----------------------------------------------------

set.seed(99)

# Simular datos con 5 predictoras
n <- 80
X1 <- rnorm(n, 20, 5)
X2 <- rnorm(n, 15, 4)
X3 <- rnorm(n, 30, 6)
X4 <- rnorm(n, 10, 3)
X5 <- rnorm(n, 25, 5)

# Y depende fuertemente de X3 y X4, poco de X1, X2, X5
Y <- 10 + 0.2*X1 - 0.1*X2 + 1.5*X3 + 1.2*X4 + 0.05*X5 + rnorm(n, 0, 8)

datos <- data.frame(Y, X1, X2, X3, X4, X5)

# --- Modelo completo (FM) ---
modelo_completo <- lm(Y ~ X1 + X2 + X3 + X4 + X5, data = datos)
summary(modelo_completo)

# --- Modelo reducido (RM): H0: beta1 = beta2 = beta5 = 0 ---
modelo_reducido <- lm(Y ~ X3 + X4, data = datos)

# --- Prueba F via anova() (usa SSextra automaticamente) ---
anova(modelo_reducido, modelo_completo)

# --- Calculo manual del estadistico F0 ---
SSE_RM <- sum(residuals(modelo_reducido)^2)
SSE_FM <- sum(residuals(modelo_completo)^2)
r  <- modelo_reducido$df.residual - modelo_completo$df.residual  # grados de libertad de la hipotesis
MSE_FM <- SSE_FM / modelo_completo$df.residual

SSH <- SSE_RM - SSE_FM
MSH <- SSH / r
F0  <- MSH / MSE_FM

cat("F0 calculado manualmente:", F0, "\n")
cat("Valor p:", pf(F0, r, modelo_completo$df.residual, lower.tail = FALSE), "\n")

# -----------------------------------------------------
# Prueba de hipotesis lineal general: H0: beta1 = beta2
# usando el paquete 'car' -> funcion linearHypothesis()
# -----------------------------------------------------
# install.packages("car")
library(car)

linearHypothesis(modelo_completo, "X1 = X2")

# Prueba conjunta de varias restricciones lineales:
# H0: X1 = 0, X2 = 0, X5 = 0  (equivalente al ejemplo SSextra anterior)
linearHypothesis(modelo_completo, c("X1 = 0", "X2 = 0", "X5 = 0"))
```

**Interpretación esperada:** el `anova(modelo_reducido, modelo_completo)` debe arrojar un estadístico F y un valor-p idénticos a los calculados manualmente (`F0` y su valor-p). Si el valor-p es mayor a 0.05, no se rechaza $H_0$, es decir, no hay evidencia de que `X1`, `X2` y `X5` aporten significativamente al modelo dado que `X3` y `X4` ya están presentes — consistente con cómo se simularon los datos (coeficientes pequeños para X1, X2, X5). La función `linearHypothesis()` del paquete `car` confirma este resultado y, además, permite probar restricciones más generales como igualdad entre coeficientes.

---
