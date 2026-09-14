# 15 · M2. Causas y Efectos

**Curso:** Modelos Estadísticos para la toma de decisiones
**Unidad:** 2 — Modelo de Regresión Lineal Múltiple
**Fuente original:** sección `M2` de `full_context.md`

---

## Descripción corta

Este tema profundiza en el **origen** de la multicolinealidad y en sus **manifestaciones prácticas** dentro del modelo de regresión. Entre las causas más comunes están: la correlación natural entre variables predictoras que capturan información similar (ej. área construida y número de habitaciones); la inclusión de variables derivadas o calculadas a partir de otras ya presentes en el modelo (ej. IMC calculado a partir de altura y peso); variables categóricas relacionadas entre sí (regiones o categorías similares); el sobreajuste por incluir demasiadas predictoras respecto al número de observaciones disponibles; variables que miden conceptos muy similares (distintas medidas de ingreso); y errores de medición que generan correlaciones aparentes entre variables sin relación causal real. En cuanto a los **efectos**, el más importante es la **inflación de las varianzas** de los estimadores, cuantificable a través del término $c_{jj}^*=1/(1-R_j^2)$, donde $R_j^2$ es el coeficiente de determinación de regresar la variable $X_j$ sobre las demás predictoras del modelo — cuanto más "explicable" es una predictora por las otras, mayor es la inflación de su varianza. Otro efecto es la obtención de coeficientes $\hat\beta_j$ muy grandes en valor absoluto, relacionado con una **traza grande** de la matriz $(X'X)^{-1}$ (suma de los inversos de los valores propios de $X'X$), lo que indica mayor distancia entre el estimador y el verdadero valor poblacional. También pueden aparecer **coeficientes con signo contrario al esperado** teóricamente, y el fenómeno clásico de una **regresión globalmente significativa** (prueba F) pero con **ningún coeficiente individualmente significativo** (pruebas t), evidenciando que el modelo predice bien en conjunto pero no logra aislar el efecto específico de cada predictora correlacionada.

## Modelamiento matemático

**Inflación de la varianza del estimador (con variables escaladas de longitud unitaria):**

V(\hat\beta_j^*) = \sigma^2c_{jj}^*

**Fórmula del término de inflación:**

c_{jj}^* = \frac{1}{1-R_j^2}

donde $R_j^2$ es el coeficiente de determinación de la regresión de $X_j$ (como respuesta) sobre las demás predictoras del modelo.

**Traza de la matriz $(X'X)^{-1}$ (suma de los estimadores de varianza normalizados):**

traza\left[(X'X)^{-1}\right] = \sum_{j=1}^{p}\frac{1}{\lambda_j}

donde $\lambda_j>0$ son los valores propios de la matriz $X'X$.

**Relación entre traza grande y distancia del estimador al parámetro verdadero:**

traza\left[(X'X)^{-1}\right) \text{ grande} \quad \Rightarrow \quad |\hat\beta-\beta| \text{ grande (esperado)}

## Explicación del modelamiento

- El término $c_{jj}^*=1/(1-R_j^2)$ es, en esencia, el **Factor de Inflación de Varianza (VIF)** presentado de forma explícita: si $X_j$ puede explicarse casi perfectamente por las demás predictoras ($R_j^2\to1$), entonces $c_{jj}^*\to\infty$, y la varianza del estimador correspondiente se dispara. Esto formaliza matemáticamente por qué la multicolinealidad "infla" la incertidumbre sobre los coeficientes.
- La **traza de $(X'X)^{-1}$** conecta el problema con los **valores propios (eigenvalores)** de $X'X$: cuando hay multicolinealidad, algunos valores propios $\lambda_j$ se vuelven muy pequeños (cercanos a cero, reflejando casi-singularidad), lo que hace que $1/\lambda_j$ sea muy grande y dispare la traza total — este es el fundamento matemático detrás del diagnóstico por **índice de condición**, que se explorará en el tema de diagnóstico.
- Los **coeficientes con signo contrario al esperado** ocurren porque, en presencia de alta correlación entre predictoras, el algoritmo de MCO "reparte" de forma inestable el efecto total entre las variables correlacionadas; pequeñas perturbaciones en los datos pueden hacer que ese reparto cambie drásticamente, incluso invirtiendo signos.
- El patrón de **"F significativa, pero ningún t individual significativo"** es quizás el síntoma más reconocible en la práctica: el conjunto de predictoras correlacionadas sí aporta poder explicativo conjunto, pero individualmente sus errores estándar son tan grandes (por la inflación de varianza) que ningún coeficiente supera el umbral de significancia por separado.
- Entender las **causas** (más que solo los síntomas) permite prevenir la multicolinealidad desde el diseño del modelo: evitar incluir variables redundantes o derivadas de otras ya presentes, y ser cauteloso con el número de predictoras relativo al tamaño de muestra.

## En cortas palabras

Este tema explica **por qué aparece la multicolinealidad** (variables redundantes, derivadas, o demasiadas predictoras para pocos datos) y **cómo se manifiesta matemáticamente** en el modelo: varianzas infladas, coeficientes inestables o con signo contrario al esperado, y la paradoja de un modelo significativo en conjunto pero sin variables individualmente significativas.

## Casos de uso y aplicación

- **Diseño de modelos predictivos:** anticipar y evitar la inclusión de variables redundantes o derivadas antes de ajustar el modelo.
- **Auditoría de modelos ya ajustados:** explicar por qué un modelo tiene $R^2$ alto pero coeficientes no significativos, y descartar que sea un problema de especificación distinto a multicolinealidad.
- **Ingeniería de características (feature engineering) en ciencia de datos:** decidir qué variables derivadas incluir sin generar redundancia excesiva.
- **Estudios con variables similares (ej. finanzas, salud):** identificar cuándo múltiples indicadores están midiendo esencialmente el mismo concepto subyacente.
- **Justificación técnica para aplicar VIF o análisis de valores propios:** este marco matemático es la base conceptual de los diagnósticos formales de multicolinealidad (tema siguiente).

## Ejemplo

**Nombre script:** `causas_efectos_multicolinealidad.R`

```r
# -----------------------------------------------------
# causas_efectos_multicolinealidad.R
# Ejemplo: Ilustracion de la inflacion de varianza (c*jj)
# y el patron "F significativa, ningun t individual"
# -----------------------------------------------------

set.seed(88)

n <- 100

# Simular tres predictoras, dos de ellas altamente correlacionadas
X1 <- rnorm(n, 50, 10)
X2 <- 0.95 * X1 + rnorm(n, 0, 2)   # X2 altamente explicada por X1
X3 <- rnorm(n, 30, 8)              # independiente

Y <- 20 + 1.2 * X1 + 0.8 * X2 + 0.5 * X3 + rnorm(n, 0, 6)

datos <- data.frame(Y, X1, X2, X3)

# --- Modelo completo ---
modelo <- lm(Y ~ X1 + X2 + X3, data = datos)
summary(modelo)
# Se espera: F global significativa, pero X1 y/o X2 posiblemente no significativas

# -----------------------------------------------------
# Calculo manual de c*jj = 1/(1 - R2_j) para cada predictora
# -----------------------------------------------------

# R2 de X1 explicada por las demas predictoras (X2, X3)
R2_X1 <- summary(lm(X1 ~ X2 + X3, data = datos))$r.squared
c_X1 <- 1 / (1 - R2_X1)

# R2 de X2 explicada por las demas predictoras (X1, X3)
R2_X2 <- summary(lm(X2 ~ X1 + X3, data = datos))$r.squared
c_X2 <- 1 / (1 - R2_X2)

# R2 de X3 explicada por las demas predictoras (X1, X2)
R2_X3 <- summary(lm(X3 ~ X1 + X2, data = datos))$r.squared
c_X3 <- 1 / (1 - R2_X3)

cat("c*jj para X1:", c_X1, "\n")
cat("c*jj para X2:", c_X2, "\n")
cat("c*jj para X3:", c_X3, "\n")
# X1 y X2 deben mostrar valores altos (inflacion), X3 cercano a 1

# --- Verificacion con VIF del paquete car (equivalente a c*jj) ---
library(car)
vif(modelo)

# -----------------------------------------------------
# Traza de (X'X)^-1 y valores propios de X'X
# -----------------------------------------------------
X <- cbind(1, X1, X2, X3)
XtX <- t(X) %*% X

valores_propios <- eigen(XtX)$values
print(valores_propios)  # el mas pequeno indica cercania a singularidad

traza <- sum(diag(solve(XtX)))
cat("Traza de (X'X)^-1:", traza, "\n")
```

**Interpretación esperada:** los valores de `c_X1` y `c_X2` deben ser considerablemente mayores que `c_X3` (que debería estar cercano a 1), confirmando que la inflación de varianza afecta específicamente a las variables correlacionadas entre sí. El resultado de `vif(modelo)` debe coincidir aproximadamente con los valores `c*jj` calculados manualmente. Es probable que en `summary(modelo)` la prueba F global sea significativa, mientras que `X1` y/o `X2` no resulten individualmente significativas en sus pruebas t — ilustrando el efecto clásico descrito en la teoría.

---
