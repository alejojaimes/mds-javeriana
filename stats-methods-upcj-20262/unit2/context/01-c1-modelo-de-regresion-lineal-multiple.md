# 01 · C1. Modelo de Regresión Lineal Múltiple

**Curso:** Modelos Estadísticos para la toma de decisiones
**Unidad:** 2 — Modelo de Regresión Lineal Múltiple
**Fuente original:** sección `C1` de `full_context.md`

---

## Descripción corta

El modelo de regresión lineal múltiple es una técnica estadística que permite modelar y analizar la relación entre una variable respuesta cuantitativa (Y) y dos o más variables predictoras (X₁, X₂,…, Xₖ), formuladas simultáneamente en un único modelo lineal. Es una extensión del modelo de regresión lineal simple, que solo contempla una variable independiente. Se asume que las variables predictoras aportan información no redundante entre sí (baja asociación lineal), y que los errores del modelo son independientes, normales, con media cero y varianza constante. Entre sus principales aplicaciones están: el análisis de relaciones entre variables (estimando cómo cambia una variable en función de otra), la predicción de una variable respuesta a partir de variables conocidas, y el control estadístico mediante la inclusión de variables adicionales que aíslan efectos específicos. El modelo es "lineal" porque lo es en sus parámetros (los β), no necesariamente en la forma geométrica de la superficie de respuesta. Las variables predictoras pueden ser cuantitativas, cualitativas (categóricas, mediante variables indicadoras 0/1) o polinómicas (X², X³, etc.), mientras que la variable dependiente siempre se considera cuantitativa.

## Modelamiento matemático

**Ecuación del modelo:**

$$
Y_i = \beta_0 + \beta_1 X_{i1} + \beta_2 X_{i2} + \cdots + \beta_k X_{ik} + \varepsilon_i, \quad i = 1, 2, \dots, n
$$

**Respuesta media (superficie de regresión):**

$$
E(Y \mid X_1, X_2, \dots, X_k) = \beta_0 + \beta_1 X_1 + \beta_2 X_2 + \cdots + \beta_k X_k
$$

**Distribución del modelo bajo supuestos de normalidad:**

$$
Y_i \mid X_{i1},\dots,X_{ik} \overset{\text{ind}}{\sim} N(\beta_0 + \beta_1 X_{i1} + \cdots + \beta_k X_{ik},\ \sigma^2), \quad i = 1,\dots,n
$$

Donde:

- $\beta_0, \beta_1, \dots, \beta_k$: son los $p = k+1$ parámetros a estimar.
- $X_{i1}, \dots, X_{ik}$: valores de las $k$ variables predictoras en la observación $i$.
- $\varepsilon_i \overset{\text{iid}}{\sim} N(0, \sigma^2)$: errores independientes, idénticamente distribuidos, con media cero y varianza constante.

## Explicación del modelamiento

- **β₀ (intercepto):** representa la respuesta media de Y cuando todas las predictoras valen cero (X₁,…,Xₖ)=(0,…,0). Solo es interpretable si esa coordenada está dentro del rango observado de los datos.
- **βⱼ (j=1,…,k):** indica el cambio esperado en la respuesta media de Y por cada unidad de incremento en Xⱼ, manteniendo las demás predictoras constantes. A esto se le llama **efecto aditivo** o **coeficiente de regresión parcial**, pues refleja el efecto de esa variable en presencia de las demás.
- La ecuación representa geométricamente un **hiperplano** en un espacio de dimensión k+1 (la "superficie de regresión").
- El modelo es lineal **en los parámetros**, no en la forma de la superficie (por ejemplo, $\beta_0 \exp{\beta_1 X_{i1} + \cdots}$ ya no sería lineal en parámetros).

## En cortas palabras

<aside>
💡

Este modelo sirve para **predecir o explicar el comportamiento de una variable numérica usando varias variables al mismo tiempo**, cuantificando cuánto influye cada una por separado mientras controla el efecto de las demás.

</aside>

## Casos de uso y aplicación

- **Economía/Finanzas:** predecir el precio de una vivienda en función de área, número de habitaciones, ubicación y antigüedad.
- **Marketing:** estimar ventas en función de inversión en distintos canales publicitarios (TV, radio, redes).
- **Salud:** modelar la presión arterial en función de edad, peso, consumo de sal y actividad física.
- **Ingeniería/Industria:** predecir el rendimiento de un proceso en función de temperatura, presión y tiempo.
- **Educación:** analizar el rendimiento académico en función de horas de estudio, asistencia y nivel socioeconómico.

## Ejemplo (código en R)

Como no se observó un ejemplo explícito en las capturas, se propone uno aplicado a precios de viviendas:

**Nombre script:** `mrlm_previo_vivienda.R`

```r
# -----------------------------------------------------
# Ejemplo: Modelo de Regresión Lineal Múltiple en R
# Predicción del precio de una vivienda
# -----------------------------------------------------

# Datos simulados
set.seed(123)
n <- 50
area       <- rnorm(n, mean = 120, sd = 30)     # m2
habitaciones <- sample(1:5, n, replace = TRUE)  # numero de habitaciones
antiguedad  <- rnorm(n, mean = 15, sd = 8)       # anios

# Variable respuesta (precio en millones), con relacion lineal + ruido
precio <- 50 + 1.8 * area + 12 * habitaciones - 0.9 * antiguedad + rnorm(n, 0, 10)

datos <- data.frame(precio, area, habitaciones, antiguedad)

# Ajuste del modelo de regresión lineal múltiple
modelo <- lm(precio ~ area + habitaciones + antiguedad, data = datos)

# Resumen del modelo: coeficientes, p-valores, R^2
summary(modelo)

# Predicción para una vivienda nueva
nueva_vivienda <- data.frame(area = 100, habitaciones = 3, antiguedad = 5)
predict(modelo, newdata = nueva_vivienda)

# Diagnostico de supuestos (normalidad, homocedasticidad)
par(mfrow = c(2, 2))
plot(modelo)
```

!image.png

!image.png

### 1. Residuals vs Fitted

Evalúa **linealidad** y **homocedasticidad** (varianza constante). La línea roja se mantiene relativamente cerca de cero y sin un patrón curvo marcado, lo cual es buena señal. Los residuos parecen distribuirse aleatoriamente alrededor de 0, sin evidencia fuerte de no linealidad.

### 2. Q-Q Residuals

Evalúa **normalidad** de los residuos. Los puntos deberían seguir la línea diagonal punteada. Aquí se ve que la mayoría de puntos centrales se ajustan bien, pero hay cierta desviación en la cola superior derecha (puntos como el 12, 43, 9), sugiriendo una **ligera asimetría o colas más pesadas** de lo normal. No es crítico, pero vale la pena vigilarlo.

### 3. Scale-Location

Evalúa también **homocedasticidad**, pero con la raíz de los residuos estandarizados. La línea roja es razonablemente horizontal, lo que indica que la dispersión de los residuos es aproximadamente constante a lo largo de los valores ajustados (buena señal).

### 4. Residuals vs Leverage

Identifica **observaciones influyentes** (outliers con alto apalancamiento) usando la distancia de Cook. Ninguna observación cruza la línea de 0.5 de distancia de Cook, por lo que **no hay puntos que dominen el modelo de forma crítica**, aunque la observación **12** aparece repetidamente destacada en varios gráficos, por lo que conviene revisarla manualmente.

**Interpretación esperada:** cada coeficiente $\beta_j$ mostrará cuánto cambia el precio esperado por cada unidad adicional de esa variable (por ejemplo, cuánto aumenta el precio por cada m² adicional), manteniendo las demás variables fijas.

---
