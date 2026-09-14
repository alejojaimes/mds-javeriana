# 3. Experiencia

En esta unidad se presentan los principales conceptos del **Modelo de Regresión Lineal Múltiple** (RLM), su estructura en forma matricial, estimación por el método de Mínimos Cuadrados Ordinarios (MCO), las propiedades de los estimadores, los supuestos que lo rigen, la validación de los mismos, inferencia tanto para los estimadores como las predicciones y pronósticos de la variable dependiente, el problema de la multicolinealidad y el código en R relacionado con las anteriores estimaciones y validaciones.

El siguiente es el contenido de la unidad:

- **Conceptos**
    - Modelo de Regresión Lineal Múltiple
    - Correlación
    - Álgebra Lineal
    - Notación matricial del modelo de regresión
- **Estimación**
    - Mínimos cuadrados ordinarios
    - Propiedades de los estimadores
    - Validación de los supuestos
- **Inferencia**
    - Inferencia sobre los parámetros
    - Inferencia sobre un subconjunto de parámetros
    - Pronósticos
- **Ajustes del modelo**
    - Indicadores de ajustes
    - Validación cruzada
- **Variables categóricas**
    - En el modelo de Regresión Lineal Múltiple
- **Multicolinealidad**
    - Multicolinealidad
    - Causas/Efectos
    - Diagnóstico
    - Alternativas
- **Código R**
    - Análisis previo
    - Estimación de Mínimos Cuadrados Ordinarios
    - Validación cruzada
    - Mapa

---

## C1. Modelo de Regresión Lineal Múltiple

### Descripción corta

El modelo de regresión lineal múltiple es una técnica estadística que permite modelar y analizar la relación entre una variable respuesta cuantitativa (Y) y dos o más variables predictoras (X₁, X₂,…, Xₖ), formuladas simultáneamente en un único modelo lineal. Es una extensión del modelo de regresión lineal simple, que solo contempla una variable independiente. Se asume que las variables predictoras aportan información no redundante entre sí (baja asociación lineal), y que los errores del modelo son independientes, normales, con media cero y varianza constante. Entre sus principales aplicaciones están: el análisis de relaciones entre variables (estimando cómo cambia una variable en función de otra), la predicción de una variable respuesta a partir de variables conocidas, y el control estadístico mediante la inclusión de variables adicionales que aíslan efectos específicos. El modelo es "lineal" porque lo es en sus parámetros (los β), no necesariamente en la forma geométrica de la superficie de respuesta. Las variables predictoras pueden ser cuantitativas, cualitativas (categóricas, mediante variables indicadoras 0/1) o polinómicas (X², X³, etc.), mientras que la variable dependiente siempre se considera cuantitativa.

### Modelamiento matemático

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

### Explicación del modelamiento

- **β₀ (intercepto):** representa la respuesta media de Y cuando todas las predictoras valen cero (X₁,…,Xₖ)=(0,…,0). Solo es interpretable si esa coordenada está dentro del rango observado de los datos.
- **βⱼ (j=1,…,k):** indica el cambio esperado en la respuesta media de Y por cada unidad de incremento en Xⱼ, manteniendo las demás predictoras constantes. A esto se le llama **efecto aditivo** o **coeficiente de regresión parcial**, pues refleja el efecto de esa variable en presencia de las demás.
- La ecuación representa geométricamente un **hiperplano** en un espacio de dimensión k+1 (la "superficie de regresión").
- El modelo es lineal **en los parámetros**, no en la forma de la superficie (por ejemplo, $\beta_0 \exp{\beta_1 X_{i1} + \cdots}$ ya no sería lineal en parámetros).

### En cortas palabras

<aside>
💡

Este modelo sirve para **predecir o explicar el comportamiento de una variable numérica usando varias variables al mismo tiempo**, cuantificando cuánto influye cada una por separado mientras controla el efecto de las demás.

</aside>

### Casos de uso y aplicación

- **Economía/Finanzas:** predecir el precio de una vivienda en función de área, número de habitaciones, ubicación y antigüedad.
- **Marketing:** estimar ventas en función de inversión en distintos canales publicitarios (TV, radio, redes).
- **Salud:** modelar la presión arterial en función de edad, peso, consumo de sal y actividad física.
- **Ingeniería/Industria:** predecir el rendimiento de un proceso en función de temperatura, presión y tiempo.
- **Educación:** analizar el rendimiento académico en función de horas de estudio, asistencia y nivel socioeconómico.

### Ejemplo (código en R)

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

#### 1. Residuals vs Fitted

Evalúa **linealidad** y **homocedasticidad** (varianza constante). La línea roja se mantiene relativamente cerca de cero y sin un patrón curvo marcado, lo cual es buena señal. Los residuos parecen distribuirse aleatoriamente alrededor de 0, sin evidencia fuerte de no linealidad.

#### 2. Q-Q Residuals

Evalúa **normalidad** de los residuos. Los puntos deberían seguir la línea diagonal punteada. Aquí se ve que la mayoría de puntos centrales se ajustan bien, pero hay cierta desviación en la cola superior derecha (puntos como el 12, 43, 9), sugiriendo una **ligera asimetría o colas más pesadas** de lo normal. No es crítico, pero vale la pena vigilarlo.

#### 3. Scale-Location

Evalúa también **homocedasticidad**, pero con la raíz de los residuos estandarizados. La línea roja es razonablemente horizontal, lo que indica que la dispersión de los residuos es aproximadamente constante a lo largo de los valores ajustados (buena señal).

#### 4. Residuals vs Leverage

Identifica **observaciones influyentes** (outliers con alto apalancamiento) usando la distancia de Cook. Ninguna observación cruza la línea de 0.5 de distancia de Cook, por lo que **no hay puntos que dominen el modelo de forma crítica**, aunque la observación **12** aparece repetidamente destacada en varios gráficos, por lo que conviene revisarla manualmente.

**Interpretación esperada:** cada coeficiente $\beta_j$ mostrará cuánto cambia el precio esperado por cada unidad adicional de esa variable (por ejemplo, cuánto aumenta el precio por cada m² adicional), manteniendo las demás variables fijas.

---

## C2. Correlación y Análisis de Asociaciones

### Descripción corta

La correlación es un concepto fundamental en ciencia de datos que permite medir el grado de asociación entre un par de variables, identificando patrones, tendencias y relaciones en un conjunto de datos. Su magnitud es numérica y el coeficiente adecuado depende del tipo y escala de medición de las variables: Pearson (relación lineal entre variables continuas), Spearman (basado en rangos, útil para escalas de intervalo o datos de cuestionarios), Kendall (concordancia entre clasificaciones), Correlación Parcial (asociación entre dos variables controlando el efecto de otras), Coeficiente de Concordancia (acuerdo entre evaluadores sobre variables categóricas), Coeficiente de Asociación (dependencia en tablas de contingencia) y el coeficiente de Goodman y Kruskal (fuerza y dirección entre variables categóricas ordinales). Antes de ajustar un modelo de regresión, es recomendable explorar gráficamente la naturaleza y fuerza de las asociaciones mediante una matriz de gráficas de dispersión, que permite visualizar si las predictoras se relacionan linealmente con la respuesta y entre sí. Se espera que entre las variables predictoras no existan correlaciones lineales fuertes (ρ=0), ya que de lo contrario se genera información redundante y un problema de **multicolinealidad**, el cual puede afectar la estimación del modelo y su inferencia posterior.

### Modelamiento matemático

**Coeficiente de correlación de Pearson:**

$$
\hat{\rho}{XY} = \frac{\sum{i=1}^{n}(X_i - \bar{X})(Y_i - \bar{Y})}{\sqrt{\sum_{i=1}^{n}(X_i - \bar{X})^2}\sqrt{\sum_{i=1}^{n}(Y_i - \bar{Y})^2}}
$$

Donde $-1 \leq \hat{\rho}_{XY} \leq 1$.

**Prueba de hipótesis sobre significancia de la correlación:**

$$
H_0: \rho = 0 \quad \text{vs} \quad H_a: \rho \neq 0
$$

**Condición ideal entre predictoras (para evitar multicolinealidad):**

$$
\rho_{X_j, X_l} \approx 0, \quad \forall j \neq l
$$

**Caso de multicolinealidad perfecta (sin solución por MCO):**

$$
X_1 = a X_2
$$

### Explicación del modelamiento

- El coeficiente $\hat{\rho}$ cuantifica la **fuerza y dirección** de la relación lineal entre dos variables: cercano a 1 indica relación positiva fuerte, cercano a -1 relación negativa fuerte, y cercano a 0 ausencia de relación lineal.
- La **matriz de correlaciones** resume en una tabla los coeficientes entre la variable respuesta y cada predictora, y también entre todas las predictoras entre sí.
- La **prueba de hipótesis** ($H_0: \rho=0$) determina si la correlación observada es estadísticamente significativa o podría deberse al azar.
- Cuando dos variables predictoras están fuertemente correlacionadas entre sí (como en el ejemplo edad vs. antigüedad, $\hat{\rho}=0.872)$, aportan información redundante al modelo, generando **multicolinealidad**, lo cual puede inflar la varianza de los coeficientes estimados y dificultar su interpretación.
- Si la relación es perfecta ($X_1 = aX_2$), el método de Mínimos Cuadrados Ordinarios (MCO) **no tiene solución matemática** (multicolinealidad perfecta).

### En cortas palabras

<aside>
💡

La correlación sirve para **detectar y medir qué tan relacionadas están dos variables entre sí**, tanto para explorar relaciones con la variable respuesta como para anticipar problemas de redundancia (multicolinealidad) entre las variables predictoras antes de ajustar un modelo.

</aside>

### Casos de uso y aplicación

- **Análisis exploratorio de datos (EDA):** identificar qué variables predictoras están más asociadas a la variable respuesta antes de construir un modelo.
- **Diagnóstico de multicolinealidad:** detectar predictoras redundantes (ej. edad y antigüedad) antes de incluirlas juntas en un modelo de regresión.
- **Recursos Humanos:** analizar relación entre ausentismo laboral, edad, antigüedad y salario para diseñar políticas de retención.
- **Estudios de mercado:** medir asociación entre variables de comportamiento del consumidor.
- **Validación de encuestas:** usar Spearman o Kendall para evaluar consistencia entre preguntas o evaluadores.

### Ejemplo

**Nombre script:** `correlacion_ausentismo.R`

```r
# -----------------------------------------------------
# correlacion_ausentismo.R
# Ejemplo: Exploracion de correlaciones y multicolinealidad
# Dataset: ausentismo (paquete MOD)
# -----------------------------------------------------

# Cargar librerias necesarias
# install.packages("GGally")  # si no esta instalada
library(GGally)

# Cargar datos (ejemplo simulado si no se tiene el paquete MOD)
set.seed(123)
n <- 60
edad   <- round(rnorm(n, mean = 38, sd = 10))
antg   <- round(edad * 0.6 + rnorm(n, 0, 3))   # correlacionada con edad
sala   <- round(1000 + antg * 20 + rnorm(n, 0, 300))
ausen  <- round(15 - 0.2 * edad - 0.15 * antg + rnorm(n, 0, 2))
ausen  <- pmax(ausen, 0)

datos <- data.frame(ausen, edad, antg, sala)

# Matriz de correlaciones simple
matriz_cor <- cor(datos)
round(matriz_cor, 3)

# Prueba de significancia para una correlacion especifica (edad vs antg)
cor.test(datos$edad, datos$antg)

# Matriz de dispersion con correlaciones y densidades (ggpairs)
ggpairs(datos)

# Visualizacion simple con pairs()
pairs(datos)
```

**Interpretación esperada:** el resultado mostrará que `edad` y `antg` tienen una correlación alta y significativa, evidenciando un posible problema de multicolinealidad si ambas se incluyen juntas en un modelo de regresión múltiple.

!image.png

!image.png

### Interpretación del gráfico de dispersión (`pairs(datos)`)

- **ausen vs edad:** se observa una tendencia decreciente clara — a mayor edad, menor ausentismo. Relación negativa moderada-fuerte.
- **ausen vs antg:** también decreciente, similar a la relación con edad — empleados más antiguos faltan menos.
- **ausen vs sala:** relación negativa más difusa, con más dispersión (menos clara que las anteriores).
- **edad vs antg:** este es el patrón más marcado del gráfico — una nube de puntos que sigue casi una línea recta ascendente. Esto **confirma visualmente la multicolinealidad** que ya habías detectado con la matriz de correlación ($\hat\rho \approx 0.7$–$0.8$ dependiendo de tu simulación).
- **edad vs sala** y **antg vs sala:** relación positiva pero con bastante dispersión, más débil que la anterior.

### Conclusión práctica

El patrón visual confirma lo que arroja la matriz numérica: **edad y antigüedad están altamente correlacionadas**, por lo que incluir ambas simultáneamente como predictoras en un modelo de regresión múltiple generaría redundancia de información y problemas de multicolinealidad (inflación de varianza en los coeficientes, coeficientes inestables o con signos contraintuitivos).

**Recomendación:** para un modelo posterior, considera usar solo una de las dos variables (edad **o** antigüedad), o aplicar una técnica de reducción de dimensionalidad / regularización (ej. Ridge) si necesitas conservar ambas.

---

## C3. Álgebra Lineal para MCO - Vectores, Matrices y Formas Cuadráticas

### Descripción corta

Este bloque revisa los conceptos fundamentales de álgebra lineal (vectores y matrices) necesarios para entender la estimación por Mínimos Cuadrados Ordinarios (MCO) y la inferencia estadística bajo el enfoque matricial en regresión. Un **vector** es un arreglo de números con dimensión, magnitud y dirección, sobre el cual se definen operaciones como suma, producto escalar y producto punto; un conjunto de vectores es **linealmente independiente** si ninguno se puede expresar como combinación lineal de los demás. Una **matriz** es un arreglo de números organizado en filas y columnas, usado para representar sistemas de ecuaciones y transformaciones lineales. Se destacan tipos especiales: la **matriz cuadrada** (igual número de filas y columnas), la **matriz singular** (determinante cero, sin inversa), la **matriz identidad** (neutro multiplicativo), la **matriz transpuesta** (intercambio de filas por columnas) y la **matriz inversa** (existe solo si el determinante es distinto de cero). También se presentan propiedades clave como la traspuesta de un producto, matrices simétricas e idempotentes, formas cuadráticas y matrices definidas/semidefinidas positivas, así como derivadas vectoriales y matriciales. Finalmente, se revisan resultados distribucionales para vectores aleatorios normales multivariados, que permiten establecer que ciertas formas cuadráticas siguen una distribución chi-cuadrado (posiblemente no central) y determinar condiciones de independencia entre formas cuadráticas y lineales. Estos resultados son la base teórica para deducir los estimadores de MCO y sus propiedades distribucionales.

### Modelamiento matemático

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

### Explicación del modelamiento

- Los **vectores** y **matrices** son la estructura que permite representar de forma compacta el modelo de regresión múltiple ($Y = X\beta + \varepsilon$) y resolverlo mediante operaciones algebraicas.
- La **matriz inversa** es clave porque el estimador de MCO se calcula como $\hat\beta = (X'X)^{-1}X'Y$; si $X'X$ es singular (columnas de $X$ linealmente dependientes = multicolinealidad perfecta), no existe solución.
- Las **formas cuadráticas** ($x'Ax$) son la base para construir sumas de cuadrados (SCE, SCR, SCT) en regresión, y su condición de ser matrices **idempotentes** determina que sigan una distribución **chi-cuadrado**, esencial para las pruebas F y t en inferencia.
- Las propiedades de **matrices simétricas e idempotentes** ($AA=A$, y si $A$ es simétrica idempotente entonces $I-A$ también lo es) explican por qué la suma de cuadrados de residuales y de regresión se distribuyen independientemente como chi-cuadrado, sustentando la prueba F global del modelo.
- Los **resultados distribucionales** muestran bajo qué condiciones dos formas cuadráticas (o una forma cuadrática y una lineal) son estadísticamente independientes, lo cual es la base teórica que permite separar la variabilidad explicada de la no explicada en el análisis de varianza (ANOVA) de la regresión.

### En cortas palabras

<aside>
💡

Este marco de álgebra lineal es el **lenguaje matemático** que permite escribir, resolver y hacer inferencia sobre el modelo de regresión de forma compacta y general (para cualquier número de variables), siendo la base formal que sustenta el cálculo de $\hat\beta$, las pruebas de hipótesis y la distribución de los estadísticos usados en regresión.

</aside>

### Casos de uso y aplicación

- **Estimación de parámetros por MCO:** cálculo matricial de $\hat\beta = (X'X)^{-1}X'Y$.
- **Construcción de tablas ANOVA en regresión:** las sumas de cuadrados se expresan como formas cuadráticas idempotentes.
- **Diagnóstico de multicolinealidad:** verificar si $X'X$ es singular (no invertible).
- **Machine Learning / Álgebra computacional:** operaciones matriciales son la base de modelos como PCA, redes neuronales y optimización.
- **Econometría avanzada:** pruebas de hipótesis conjuntas (test F, test de Wald) que dependen de propiedades distribucionales de formas cuadráticas.

### Ejemplo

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

### Verificación de resultados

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

### Conclusión

El ejercicio demuestra de forma práctica que:

1. La estimación por MCO ($\hat\beta = (X'X)^{-1}X'Y$) es matemáticamente equivalente a lo que hace `lm()`.
2. La matriz sombrero $H$ cumple las propiedades de idempotencia y simetría que sustentan la inferencia estadística (distribución chi-cuadrado de las sumas de cuadrados).
3. Con datos sin ruido, el ajuste es perfecto (SCE ≈ 0); con datos reales, SCE > 0 y representa la variabilidad no explicada por el modelo.

---

## C4. Notación Matricial del MRLM

### Descripción corta

El álgebra lineal permite expresar de forma compacta y general el sistema de n ecuaciones con k incógnitas que conforma el MRLM. En lugar de escribir cada ecuación individual $y_i = \beta_0 + \beta_1x_{i1} + \cdots + \beta_kx_{ik} + \varepsilon_i$, el modelo se representa matricialmente como $Y = X\beta + \varepsilon$, donde $Y$ es el vector de la variable dependiente, $X$ es la matriz de diseño con las variables independientes, $\beta$ es el vector de parámetros y $\varepsilon$ es el vector de errores. Esta notación facilita el desarrollo de pruebas y demostraciones estadísticas. A partir de aquí se introducen los **vectores aleatorios**: dado un conjunto de variables aleatorias $y_1,\dots,y_n$ con medias y varianzas propias, se definen el **vector de medias** $\mu_y$ y la **matriz de varianzas-covarianzas** $\Sigma_y$, la cual es cuadrada, simétrica, con las varianzas en la diagonal principal y las covarianzas fuera de ella. Finalmente, se presentan las propiedades de la esperanza y varianza de transformaciones lineales de vectores aleatorios ($Ay+b$), que generalizan al caso multivariado las propiedades ya conocidas del caso univariado (esperanza de una constante, varianza de una constante nula, varianza de una transformación lineal como forma cuadrática de $\Sigma_y$). Estas propiedades son la base para derivar la distribución del estimador $\hat\beta$ y su matriz de varianzas-covarianzas en MCO.

### Modelamiento matemático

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

### Explicación del modelamiento

- La notación $Y=X\beta+\varepsilon$ **generaliza** el sistema de n ecuaciones individuales en una sola expresión matricial, independientemente de cuántas observaciones ($n$) o variables predictoras ($k$) tenga el modelo.
- La **columna de unos** en $X$ corresponde al intercepto $\beta_0$, presente en todas las observaciones.
- La matriz $\Sigma_y$ resume toda la estructura de dependencia entre las variables: su **diagonal principal** contiene las varianzas individuales ($\sigma_i^2$) y los elementos **fuera de la diagonal** contienen las covarianzas entre pares de variables ($\sigma_{ij}=\sigma_{ji}$), por lo que $\Sigma_y$ siempre es simétrica.
- Las propiedades de $E[Ay+b]$ y $V[Ay+b]$ son la **generalización matricial** de las reglas univariadas conocidas (la esperanza de una constante es la constante misma, la varianza de una constante es cero, la varianza de una transformación lineal se escala por el cuadrado del coeficiente). En el caso matricial, "escalar al cuadrado" se traduce en la forma cuadrática $A\Sigma_yA'$
- Estas propiedades son la **herramienta central** para deducir que $\hat\beta=(X'X)^{-1}X'Y$ es un vector aleatorio, calcular su esperanza (insesgadez) y su matriz de varianzas-covarianzas $V(\hat\beta)=\sigma^2(X'X)^{-1}$.

### En cortas palabras

<aside>
💡

Esta notación permite **escribir y manipular el modelo de regresión múltiple de forma compacta usando matrices**, sin importar cuántas variables u observaciones tenga, y sienta las bases para calcular matemáticamente la esperanza y la variabilidad del estimador $\hat\beta$.

</aside>

### Casos de uso y aplicación

- **Estimación de $\hat\beta$ por MCO:** toda la deducción de $\hat\beta=(X'X)^{-1}X'Y$ parte de esta notación matricial.
- **Cálculo de la matriz de varianzas-covarianzas de $\hat\beta$:** necesaria para construir errores estándar, intervalos de confianza y pruebas de hipótesis sobre los coeficientes.
- **Modelos multivariados:** análisis donde se requiere estudiar simultáneamente varias variables respuesta correlacionadas.
- **Optimización de portafolios (finanzas):** la matriz de varianzas-covarianzas es central para calcular riesgo y diversificación.
- **Series de tiempo y econometría:** uso de $\Sigma_y$ para modelar la estructura de correlación temporal entre observaciones.

### Ejemplo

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

#### 1. Estimación de $\hat\beta$ (script `notacion_matricial_mrlm.R`)

| Parámetro | Valor verdadero (simulado) | $\hat\beta$ estimado |
| --- | --- | --- |
| Intercepto | 5 | -11.45 |
| X1 | 1.2 | 1.41 |
| X2 | 0.8 | 0.94 |

Los coeficientes estimados **se alejan bastante** de los valores verdaderos usados para simular los datos (especialmente el intercepto). Esto es esperable y no es un error: con solo **n = 8 observaciones** y ruido aleatorio (`rnorm(n, 0, 3)`), la estimación tiene mucha varianza. Es un buen ejemplo práctico de por qué **el tamaño de muestra importa** — con muestras pequeñas, $\hat\beta$ puede diferir sustancialmente de los parámetros poblacionales reales, aunque siga siendo insesgado "en promedio" (sobre muchas repeticiones).

#### 2. Matriz de varianzas-covarianzas $\Sigma_y$

```
      y1      y2      y3
y1  4.157  -1.185  -0.147
y2 -1.185   7.656  -1.044
y3 -0.147  -1.044   1.697
```

- **Diagonal:** varianzas de cada variable (4.157, 7.656, 1.697).
- **Fuera de la diagonal:** covarianzas entre pares (ej. $\sigma_{y1,y2}=-1.185$, relación inversa débil-moderada entre y1 y y2).
- `all.equal(Sigma_y, t(Sigma_y)) → TRUE`: **confirma la simetría** de la matriz, tal como establece la teoría ($\sigma_{ij}=\sigma_{ji}$).

#### 3. Propiedad $V[Ay] = A\Sigma_yA'$

```
V_Ay:
          [,1]       [,2]
[1,]  7.919788  -1.044284
[2,] -1.044284  10.267786
```

Esto confirma en la práctica la propiedad teórica revisada: al transformar linealmente el vector aleatorio $y$ mediante la matriz $A$ (2×3), la nueva varianza resultante ($V[Ay]$) es una matriz **2×2**, calculada exactamente como la forma cuadrática $A\Sigma_yA'$. Nota que también es simétrica, como debe ser toda matriz de varianzas-covarianzas.

---

## E1.  Estimación Cuadrados Ordinarios.

### Descripción corta

El método de Mínimos Cuadrados Ordinarios (MCO) tiene como objetivo estimar los parámetros ($\beta_i$) del modelo de regresión lineal múltiple mediante un problema de optimización: minimizar la suma de cuadrados de los errores. Aunque es un método matemático de optimización, como los datos provienen de una muestra y el modelo incorpora un término de error $\varepsilon_i$ con propiedades estadísticas ($\varepsilon_i \sim iid\ N(0,\sigma^2)$), es posible realizar inferencia (intervalos de confianza, pruebas de hipótesis) sobre los estimadores obtenidos. El modelo, expresado matricialmente como $y = X\beta + \varepsilon$, conforma un sistema de $n$ ecuaciones con $p=(k+1)$ incógnitas. Los supuestos sobre los errores implican que, en forma matricial, el vector $\varepsilon$ es un vector aleatorio normal $n$-variado con esperanza $\mathbf{0}$ y matriz de varianzas-covarianzas $\sigma^2 I_n$; en consecuencia, el vector $y$ tiene esperanza $X\beta$ y la misma matriz de varianzas-covarianzas que $\varepsilon$. La estimación por MCO consiste en encontrar el vector $\hat\beta$ que minimiza la función $S(\beta)=\varepsilon'\varepsilon$, lo cual se resuelve derivando esta función respecto a $\beta$ e igualando a cero, obteniendo las **ecuaciones normales** $X'X\hat\beta = X'y$ y, de allí, el estimador $\hat\beta = (X'X)^{-1}X'y$, que produce finalmente la ecuación de regresión ajustada.

### Modelamiento matemático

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

### Explicación del modelamiento

- El problema de MCO consiste en encontrar el vector $\hat\beta$ que hace que la **suma de cuadrados de los residuales** $S(\beta)$ sea la menor posible; geométricamente, esto equivale a encontrar el hiperplano que mejor se ajusta a la nube de puntos.
- Al expresar $S(\beta)$ como producto matricial $\varepsilon'\varepsilon$, se puede **derivar respecto al vector $\beta$** usando las reglas de derivadas matriciales vistas en la sección de álgebra lineal ($\partial(x'Ax)/\partial x = 2Ax$ si $A$ es simétrica), lo que simplifica enormemente el proceso frente a derivar cada ecuación por separado.
- Igualar la derivada a cero produce las **ecuaciones normales** $X'X\hat\beta=X'y$, un sistema lineal cuya solución requiere que $X'X$ sea **invertible** (no singular), es decir, que no exista multicolinealidad perfecta entre las predictoras.
- El estimador resultante, $\hat\beta=(X'X)^{-1}X'y$, es una **combinación lineal de las observaciones $y$**, lo cual es clave para deducir después sus propiedades distribucionales (esperanza, varianza) usando las propiedades de transformaciones lineales de vectores aleatorios vistas anteriormente.
- Como $\varepsilon$ (y por tanto $y$) se asume normal, $\hat\beta$ hereda una distribución normal multivariada, lo que habilita toda la inferencia estadística posterior (pruebas t, F, intervalos de confianza).

### En cortas palabras

<aside>
💡

MCO es el método que permite **calcular los coeficientes del modelo de regresión** encontrando los valores que hacen que la línea (o hiperplano) se ajuste lo mejor posible a los datos, minimizando el error total al cuadrado, usando álgebra matricial para resolverlo de forma general sin importar cuántas variables tenga el modelo.

</aside>

### Casos de uso y aplicación

- **Base de cualquier modelo de regresión lineal:** desde modelos simples hasta modelos múltiples complejos con decenas de predictoras.
- **Econometría:** estimación de modelos de demanda, oferta, elasticidades de precio.
- **Machine Learning:** MCO es la base conceptual de modelos de regresión lineal usados como benchmark o baseline.
- **Control de calidad e ingeniería:** ajuste de modelos predictivos de procesos industriales.
- **Finanzas:** estimación de modelos de factores (ej. CAPM) donde $\hat\beta$ tiene interpretación económica directa (beta de mercado).

### Ejemplo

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

## E2.  Propiedades de los estimadores MCO

### Descripción corta

Un estimador estadístico es una función de los valores muestrales usada para aproximar un parámetro poblacional desconocido, denotado $\hat\theta$ frente a su parámetro $\theta$. Como los datos provienen de una muestra, el estimador varía de muestra a muestra, convirtiéndose en una variable aleatoria caracterizable por un modelo de probabilidad (t-Student para los $\hat\beta_i$, bajo normalidad de los errores). Las propiedades deseables de un estimador son: **insesgadez** (su valor esperado es igual al parámetro), **consistencia** (aunque sesgado, se vuelve insesgado al crecer el tamaño de muestra), **eficiencia** (menor varianza entre estimadores insesgados) y **robustez** (mantiene insesgadez pese a datos atípicos). En el modelo de regresión lineal múltiple, el estimador $\hat\beta=(X'X)^{-1}X'y$ cumple propiedades notables: coincide con el estimador de máxima verosimilitud bajo normalidad, es **insesgado** ($E[\hat\beta]=\beta$), y su matriz de varianzas-covarianzas es $V(\hat\beta)=\sigma^2(X'X)^{-1}$. Como $\hat\beta$ es una combinación lineal de las observaciones $y$ (que son normales), cada $\hat\beta_j$ también sigue una distribución normal. Dado que $\sigma^2$ es desconocido en la práctica, se estima mediante el **Cuadrado Medio del Error (MSE)**, lo que permite obtener una estimación práctica de la matriz de varianzas-covarianzas de $\hat\beta$ y, con ello, construir los errores estándar necesarios para la inferencia sobre los parámetros del modelo.

### Modelamiento matemático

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

### Explicación del modelamiento

- La **insesgadez** de $\hat\beta$ se demuestra escribiendo el estimador como una transformación lineal $\hat\beta$=A y (con $A=(X'X)^{-1}X'$ fija) y aplicando la propiedad $E[Ay]=AE[y]$ vista en la sección de notación matricial; el resultado es exactamente $\beta$, sin importar el tamaño de muestra.
- La **matriz de varianzas-covarianzas** $V(\hat\beta)=\sigma^2(X'X)^{-1}$ se obtiene de forma análoga, aplicando la propiedad $V[Ay]=A\Sigma_yA'$. Su **diagonal principal** contiene las varianzas de cada $\hat\beta_j$, y fuera de la diagonal las covarianzas entre pares de estimadores — esto explica por qué, en presencia de multicolinealidad, estas varianzas pueden inflarse considerablemente.
- Como $\hat\beta$ es una **combinación lineal de $y$**, y $y$ es normal (por supuesto del modelo), $\hat\beta$ hereda una **distribución normal multivariada**, lo cual es la base formal para construir pruebas t e intervalos de confianza sobre cada coeficiente.
- En la práctica $\sigma^2$ es desconocido, así que se reemplaza por su estimador insesgado **MSE** (Cuadrado Medio del Error), obtenido dividiendo la suma de cuadrados de los residuales (SSE) entre los grados de libertad $(n-p)$. Este ajuste por grados de libertad es lo que hace que MSE sea insesgado para $\sigma^2$, corrigiendo el sesgo que tendría un simple promedio de residuales al cuadrado.
- El concepto de **consistencia** (ejemplificado con la varianza muestral dividida entre $n$) ilustra que un estimador puede ser sesgado en muestras pequeñas, pero ese sesgo desaparece asintóticamente cuando $n\to\infty$, algo relevante para entender por qué ciertos estimadores (como los de máxima verosimilitud en modelos no lineales) siguen siendo útiles aunque no sean insesgados.

### En cortas palabras

<aside>
💡

Este tema explica **por qué se puede confiar en los coeficientes estimados por MCO**: en promedio son correctos (insesgados), su variabilidad se puede calcular exactamente, y como siguen una distribución normal conocida, es posible construir intervalos de confianza y pruebas de hipótesis sobre ellos.

</aside>

### Casos de uso y aplicación

- **Construcción de intervalos de confianza para $\beta_j$:** usando $\hat\beta_j$ y su error estándar estimado $\sqrt{MSE\cdot c_{jj}}$.
- **Pruebas de hipótesis sobre coeficientes individuales:** determinar si una variable predictora es estadísticamente significativa.
- **Comparación de modelos o estimadores alternativos:** evaluar si un estimador regularizado (Ridge, Lasso) sacrifica insesgadez a cambio de menor varianza (trade-off sesgo-varianza).
- **Diagnóstico de multicolinealidad:** varianzas infladas en la diagonal de $V(\hat\beta)$ son señal de problemas de colinealidad entre predictoras.
- **Econometría y ciencia de datos aplicada:** cualquier reporte de "coeficiente ± error estándar" se sustenta en estas propiedades.

### Ejemplo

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

## E3.  Validación de los supuestos del modelo

### Descripción corta

La validación de supuestos se realiza principalmente a través del análisis de los residuales del modelo, definidos como $\hat\varepsilon_i=e_i=(y_i-\hat y_i)$. Dado que la magnitud de $e_i$ depende de la escala de la variable respuesta, no es posible determinar directamente cuándo un residual es "grande"; por ello se recomienda usar **residuales escalados**, que transforman los residuales crudos para tener media cero y varianza aproximadamente unitaria. Existen dos versiones principales: los **residuales estandarizados** ($d_i$), que asumen varianza constante $\sigma^2$ para todos los errores, y los **residuales estudentizados** ($r_i$), que corrigen el hecho de que los residuales $e_i$ (a diferencia de los errores $\varepsilon_i$) no tienen varianza constante ni son independientes entre sí, pues $e=(I-H)Y$ con $I-H$ una matriz simétrica e idempotente, de donde $V(e_i)=\sigma^2(1-h_{ii})$. Bajo un modelo correctamente especificado, se espera que aproximadamente el 68% de los $d_i$ o $r_i$ estén entre -1 y 1, el 95% entre -2 y 2, y el 99.7% entre -3 y 3; valores con $|d_i|>3$ o $|r_i|>3$ son indicio de observaciones atípicas potenciales. Sobre el término de error se imponen cuatro condiciones: normalidad, media cero, varianza constante e independencia mutua. Estas se validan mediante herramientas específicas: normalidad con gráficos de probabilidad normal o pruebas como Shapiro-Wilk, Kolmogorov-Smirnov, Cramér-von Mises o Anderson-Darling; varianza constante con gráficos de residuales vs. valores ajustados o la prueba de Goldfeld-Quandt; e independencia con la prueba de Durbin-Watson.

### Modelamiento matemático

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

### Explicación del modelamiento

- Los **residuales crudos** ($e_i$) no son directamente comparables entre observaciones porque su magnitud depende de la escala de $Y$; por eso se estandarizan dividiendo entre una medida de dispersión.
- Los **residuales estandarizados** ($d_i$) asumen (incorrectamente) que todos los residuales tienen la misma varianza $MSE$, lo cual es una simplificación.
- Los **residuales estudentizados** ($r_i$) son más precisos porque usan la varianza específica de cada residual, $\sigma^2(1-h_{ii})$, donde $h_{ii}$ es el elemento diagonal de la **matriz sombrero** $H$ (leverage de la observación $i$). Esto corrige el hecho —demostrado matricialmente— de que $e=(I-H)Y$ no tiene varianza constante ni es independiente entre observaciones, a diferencia de los errores teóricos $\varepsilon$.
- En muestras grandes, $h_{ii}$ tiende a ser pequeño y relativamente uniforme, por lo que $d_i$ y $r_i$ tienden a coincidir; en muestras pequeñas o con observaciones de alto leverage, la diferencia entre ambos puede ser importante.
- La regla empírica (68%-95%-99.7%) permite usar los residuales escalados como un criterio práctico para identificar **valores atípicos**: cualquier observación con $|r_i|>3$ merece revisión.
- Cada supuesto del modelo (normalidad, varianza constante, independencia) tiene una **herramienta gráfica y una prueba formal asociada**, lo que permite pasar de una inspección visual a una conclusión estadística respaldada por un valor p.

### En cortas palabras

<aside>
💡

Este tema explica **cómo revisar si el modelo de regresión cumple sus supuestos matemáticos** (normalidad, varianza constante, independencia) usando los residuales, preferiblemente en su versión escalada (estudentizada), para detectar tanto violaciones de supuestos como observaciones atípicas.

</aside>

### Casos de uso y aplicación

- **Diagnóstico post-ajuste de cualquier modelo de regresión:** paso obligatorio antes de interpretar o usar el modelo para predicción.
- **Detección de outliers e influyentes:** usar $r_i$ junto con leverage ($h_{ii}$) y distancia de Cook para identificar observaciones problemáticas.
- **Auditoría de modelos en producción (ML/Estadística aplicada):** verificar que un modelo de regresión siga siendo válido con nuevos datos.
- **Control de calidad en procesos industriales:** validar que el modelo predictivo de un proceso cumple los supuestos antes de usarlo en decisiones operativas.
- **Investigación científica y económica:** sustentar la validez de las conclusiones inferenciales (pruebas t, F) que dependen de estos supuestos.

### Ejemplo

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

#### 1. Normal Q-Q Plot

Los puntos siguen bastante bien la línea diagonal roja, especialmente en la zona central. Hay una ligera desviación en las colas (extremos inferior e izquierdo), pero no es severa. Esto sugiere que el **supuesto de normalidad de los residuales es razonable**, consistente con lo que probablemente confirmó `shapiro.test()` (valor p > 0.05).

#### 2. Residuales estudentizados vs Valores ajustados

Los residuales se distribuyen de forma bastante aleatoria alrededor de cero, sin un patrón claro de embudo (que indicaría heterocedasticidad) ni de curva (que indicaría no linealidad). Todos los valores están dentro del rango ±2, ninguno supera el umbral de ±3, por lo que **no hay evidencia de observaciones atípicas** ni de violación de varianza constante.

#### Conclusión

Con estos dos gráficos, el modelo simulado en `validacion_supuestos.R` cumple razonablemente bien los supuestos de **normalidad** y **homocedasticidad**. Para completar la validación te faltaría revisar los resultados numéricos de:

- `shapiro.test(residuales)` → confirmar normalidad formalmente.
- `gqtest(modelo)` → confirmar homocedasticidad formalmente.
- `dwtest(modelo)` → confirmar independencia (aunque con datos simulados sin estructura temporal, se espera que no haya autocorrelación).

---

## I1.  Inferencia sobre los parámetros

### Descripción corta

La inferencia sobre los parámetros del MRLM ($\beta_i$) permite obtener conclusiones estadísticamente respaldadas, reconociendo que los datos provienen de una muestra y por tanto contienen incertidumbre. Bajo los supuestos del modelo, se demuestra que el estadístico $T_j=(\hat\beta_j-\beta_j)/se(\hat\beta_j)$ sigue una distribución t-Student con $(n-p)$ grados de libertad, lo cual es la base para construir **pruebas de hipótesis** e **intervalos de confianza** sobre cada uno de los $(k+1)$ coeficientes del modelo. Las pruebas de hipótesis más comunes son las de **significancia individual** ($H_0:\beta_j=0$ vs $H_1:\beta_j\neq 0$), donde un valor-p bajo lleva a rechazar $H_0$ y concluir que la variable predictora correspondiente es significativa. De forma análoga, se construye un intervalo de confianza del $(1-\alpha)%$ para $\beta_j$ usando el percentil de la t-Student. Adicionalmente, la interpretación de los coeficientes depende de la **escala de medición** de las variables involucradas (transformaciones logarítmicas o no): en el modelo **lin-lin** un cambio unitario en $X_1$ genera un cambio de $\beta_1$ unidades en $Y$; en el **log-lin**, un cambio unitario en $X_1$ genera un cambio porcentual de $\beta_1\times100%$ en $Y$; en el **lin-log**, una variación del 1% en $X_1$ genera un cambio de $\beta_1/100$ unidades en $Y$; y en el **log-log**, un cambio del 1% en $X_1$ genera un cambio del $\beta_1$ por ciento en $Y$ (interpretación de elasticidad).

### Modelamiento matemático

**Estadístico de prueba general para el j-ésimo parámetro:**

T_j = \frac{\hat\beta_j - \beta_j}{se(\hat\beta_j)} \sim t_{n-p}, \quad j=0,1,\dots,k

**Error estándar del estimador:**

se(\hat\beta_j) = \sqrt{\hat V(\hat\beta_j)}

**Prueba de hipótesis general sobre un valor específico $B_{j,0}$:**

H_0: \beta_j = B_{j,0} \quad \text{vs} \quad H_1: \beta_j \neq B_{j,0}, \quad B_{j,0}\in\mathbb{R}

T_{j,0} = \frac{\hat\beta_j - B_{j,0}}{se(\hat\beta_j)} \overset{bajo\ H_0}{\sim} t_{n-p}

**Prueba de significancia individual (caso particular, $B_{j,0}=0$):**

H_0: \beta_j = 0 \quad \text{vs} \quad H_1: \beta_j \neq 0

T_{j,0} = \frac{\hat\beta_j}{se(\hat\beta_j)} \overset{bajo\ H_0}{\sim} t_{n-p}

**Intervalo de confianza del $(1-\alpha)%$ para $\beta_j$:**

\hat\beta_j \pm t_{\alpha/2,\ n-p}\ se(\hat\beta_j)

**Modelo lin-lin:**

Y_i = \beta_0 + \beta_1 X_{i1} + \cdots

**Modelo log-lin:**

\log(Y_i) = \beta_0 + \beta_1 X_{i1} + \cdots

**Modelo lin-log:**

Y_i = \beta_0 + \beta_1\log(X_{i1}) + \cdots

**Modelo log-log:**

\log(Y_i) = \beta_0 + \beta_1\log(X_{i1}) + \cdots

### Explicación del modelamiento

- El estadístico $T_j$ compara la **distancia entre el estimador y el valor hipotético** ($\hat\beta_j-B_{j,0}$), medida en unidades de error estándar. Bajo $H_0$ esta distancia debería ser pequeña (cercana a cero en unidades de $se$), por lo que valores muy alejados de cero llevan a rechazar $H_0$.
- La distribución **t-Student con $(n-p)$ grados de libertad** aparece porque $\sigma^2$ es desconocido y se reemplaza por su estimador MSE; esto introduce una fuente adicional de variabilidad que hace que la distribución exacta no sea normal sino t (se aproxima a normal cuando $n-p$ es grande).
- La **prueba de significancia individual** es la más usada en la práctica: si no se rechaza $H_0:\beta_j=0$, no hay evidencia estadística de que esa variable aporte información relevante al modelo (controlando por las demás predictoras).
- El **intervalo de confianza** para $\beta_j$ ofrece un rango de valores plausibles para el parámetro poblacional; si el intervalo no contiene el cero, es equivalente a rechazar $H_0:\beta_j=0$ con nivel de significancia $\alpha$.
- La **interpretación de los coeficientes** cambia radicalmente según la transformación aplicada a $Y$ y/o $X$: los modelos con logaritmo natural convierten cambios aditivos en cambios porcentuales (aproximados), lo cual es especialmente útil en economía para interpretar **elasticidades** (modelo log-log) o tasas de crecimiento (modelo log-lin).

### En cortas palabras

Este tema permite **determinar si cada variable predictora realmente influye de forma significativa sobre la variable respuesta**, y da las herramientas (pruebas de hipótesis, intervalos de confianza) para cuantificar esa influencia con un nivel de confianza estadístico, además de enseñar cómo interpretar correctamente los coeficientes según la escala de las variables (niveles, porcentajes o elasticidades).

### Casos de uso y aplicación

- **Selección de variables:** identificar qué predictoras son estadísticamente significativas para simplificar el modelo.
- **Economía y finanzas:** interpretar elasticidades de demanda/oferta usando modelos log-log.
- **Estudios de crecimiento (biología, demografía):** usar modelos log-lin para interpretar tasas de crecimiento porcentual.
- **Reportes ejecutivos y toma de decisiones:** construir intervalos de confianza para comunicar la incertidumbre de un efecto estimado (ej. "el aumento en publicidad genera entre 2 y 5 unidades más de venta con 95% de confianza").
- **Validación de teorías o hipótesis de negocio:** contrastar si un coeficiente iguala un valor teórico específico ($B_{j,0}\neq 0$), no solo si es distinto de cero.

### Ejemplo

**Nombre script:** `inferencia_parametros.R`

```r
# -----------------------------------------------------
# inferencia_parametros.R
# Ejemplo: Pruebas de hipotesis e intervalos de confianza
# sobre los parametros del modelo, y comparacion de
# interpretaciones lin-lin, log-lin, lin-log, log-log
# -----------------------------------------------------

set.seed(55)

# Simular datos
n <- 60
X1 <- runif(n, 10, 100)     # ej. inversion en publicidad
X2 <- runif(n, 1, 50)       # ej. precio del producto
Y  <- 20 + 0.8 * X1 - 1.2 * X2 + rnorm(n, 0, 15)
Y  <- pmax(Y, 1)  # asegurar valores positivos para logaritmos

datos <- data.frame(Y, X1, X2)

# --- Modelo lin-lin ---
modelo_linlin <- lm(Y ~ X1 + X2, data = datos)
summary(modelo_linlin)

# --- Intervalos de confianza para los parametros (95%) ---
confint(modelo_linlin, level = 0.95)

# --- Prueba de hipotesis manual para beta_1 (H0: beta1 = 0) ---
coefs <- summary(modelo_linlin)$coefficients
beta1_hat <- coefs["X1", "Estimate"]
se_beta1  <- coefs["X1", "Std. Error"]
t_stat    <- beta1_hat / se_beta1
gl        <- modelo_linlin$df.residual
valor_p   <- 2 * pt(-abs(t_stat), df = gl)

cat("T calculado:", t_stat, "\n")
cat("Valor p:", valor_p, "\n")

# --- Prueba de hipotesis con valor especifico (H0: beta1 = 1) ---
B0 <- 1
t_stat_B0 <- (beta1_hat - B0) / se_beta1
valor_p_B0 <- 2 * pt(-abs(t_stat_B0), df = gl)
cat("T (H0: beta1 = 1):", t_stat_B0, " | Valor p:", valor_p_B0, "\n")

# --- Modelo log-lin: interpretacion porcentual de beta1 ---
modelo_loglin <- lm(log(Y) ~ X1 + X2, data = datos)
summary(modelo_loglin)
# beta1 * 100 = cambio porcentual en Y por unidad de X1

# --- Modelo lin-log: interpretacion por variacion de 1% en X1 ---
modelo_linlog <- lm(Y ~ log(X1) + X2, data = datos)
summary(modelo_linlog)
# beta1 / 100 = cambio en unidades de Y por 1% de cambio en X1

# --- Modelo log-log: interpretacion de elasticidad ---
modelo_loglog <- lm(log(Y) ~ log(X1) + log(X2), data = datos)
summary(modelo_loglog)
# beta1 = cambio porcentual en Y por 1% de cambio en X1 (elasticidad)
```

**Interpretación esperada:** en `modelo_linlin`, el valor p asociado a `X1` en `summary()` debe coincidir con el `valor_p` calculado manualmente, confirmando la fórmula del estadístico t. Los `confint()` deben ser consistentes con los coeficientes y sus errores estándar. Al comparar los cuatro modelos (lin-lin, log-lin, lin-log, log-log), el coeficiente de `X1` cambia de interpretación: unidades absolutas, porcentaje, unidades por 1% de cambio, y elasticidad, respectivamente — aunque los datos subyacentes sean los mismos.

---

## I2.  Inferencia sobre un subconjunto de parámetros

### Descripción corta

Cuando se desea probar simultáneamente la significancia de dos o más coeficientes de regresión (un subconjunto $A$), en presencia de otros coeficientes ya incluidos en el modelo (subconjunto $B$), se recurre a las **sumas de cuadrados extra** ($SS_{extra}$), que miden la reducción marginal en la $SSE$ (o el incremento marginal en la $SSR$) producida por el subconjunto $A$, dado que $B$ ya está presente en el modelo. Esta lógica compara un **modelo completo** (con todos los coeficientes) contra un **modelo reducido** (que resulta de aplicar $H_0$, eliminando los coeficientes de $A$), y el estadístico de prueba $F_0$ es la razón entre el cuadrado medio extra y el $MSE$ del modelo completo, distribuido como una $F$ bajo $H_0$. Como caso particular, la prueba de significancia de un coeficiente individual ($H_0:\beta_j=0$) usando $SS_{extra}$ resulta equivalente a la prueba t ya conocida, cumpliéndose que $F_{j,0}=T_{j,0}^2$. De forma más general, se puede formular la **prueba de hipótesis lineal general** $H_0:L\beta=0$, donde $L$ es una matriz de constantes $m\times p$ con $r\leq m$ filas linealmente independientes, que permite expresar y probar simultáneamente sistemas de restricciones lineales sobre los parámetros (igualdad entre coeficientes, combinaciones lineales, etc.), no solo si son cero. Esta formulación es la más general de todas: las pruebas de significancia individual, de subconjuntos, y la prueba de significancia global de la regresión son casos particulares de ella.

### Modelamiento matemático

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

### Explicación del modelamiento

- La idea central es comparar dos modelos anidados: uno **completo** (FM, con todos los coeficientes) y uno **reducido** (RM, resultante de imponer las restricciones de $H_0$). La diferencia en su capacidad explicativa (medida por $SSR$ o $SSE$) es lo que se atribuye al subconjunto de coeficientes que se está probando.
- La **SSextra** cuantifica exactamente cuánto "aporta" un subconjunto de variables al modelo, controlando por las variables que ya están presentes — esto es clave porque el aporte de una variable puede cambiar dependiendo de qué otras variables ya estén en el modelo (por eso siempre se especifica "dado B").
- El estadístico $F_0$ siempre usa en el **denominador el MSE del modelo completo** (nunca del reducido), porque es el estimador más confiable de $\sigma^2$ disponible bajo el modelo más general.
- La equivalencia $F_{j,0}=T_{j,0}^2$ muestra que la prueba t para un coeficiente individual **no es un procedimiento distinto**, sino un caso particular de la lógica de comparación de modelos anidados.
- La **matriz L** en la hipótesis lineal general es la herramienta que generaliza todo: cada fila de $L\beta=0$ representa una restricción lineal (puede ser "$\beta_j=0$", "$\beta_1=\beta_2$", o combinaciones más complejas), y el número de filas linealmente independientes ($r$) determina los grados de libertad de la prueba.
- Este marco es **completamente general**: la prueba de significancia individual, la prueba de un subconjunto, y la prueba de significancia global del modelo (donde $RM: Y=\beta_0+\varepsilon$) son todos casos particulares de $H_0:L\beta=0$, cambiando solamente la forma de $L$.

### En cortas palabras

Este tema enseña **cómo comprobar si un grupo de variables (no solo una) aporta información significativa al modelo**, comparando un modelo completo contra una versión reducida sin esas variables, y generaliza esa lógica a cualquier tipo de restricción lineal sobre los coeficientes (como probar si dos efectos son iguales entre sí).

### Casos de uso y aplicación

- **Selección de variables por bloques:** probar si un grupo de variables categóricas (dummies) es conjuntamente significativo.
- **Comparación de modelos anidados:** decidir si simplificar un modelo eliminando varias variables a la vez es estadísticamente justificable.
- **Pruebas de igualdad de efectos:** verificar si dos variables predictoras tienen el mismo efecto sobre la respuesta ($\beta_1=\beta_2$), útil en estudios comparativos (ej. dos regiones, dos tratamientos).
- **Prueba de significancia global del modelo:** caso particular donde se prueba si todas las pendientes son cero simultáneamente (ANOVA de regresión).
- **Econometría y estudios experimentales:** contrastar restricciones teóricas derivadas de un modelo económico o experimental (ej. rendimientos constantes a escala, suma de elasticidades igual a 1).

### Ejemplo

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

## I3.  Inferencia sobre media y pronósticos

### Descripción corta

Este tema distingue dos problemas de inferencia distintos pero relacionados: estimar la **respuesta media** $E[Y|x_0]$ en un punto específico de las predictoras, y predecir un **valor futuro individual** $Y_0$ (no observado) en ese mismo punto. Dado un vector de valores $x_0=[1, x_{01}, x_{02},\dots,x_{0k}]$, la respuesta media es $\mu_{Y|x_0}=x_0\beta$ y se estima mediante el valor ajustado $\hat Y_0=x_0\hat\beta$, el cual es un **estimador insesgado** de la media, con varianza $\sigma^2x_0(X'X)^{-1}x_0'$. Bajo normalidad de los errores, $\hat Y_0$ es normal (por ser combinación lineal de los $\hat\beta_j$), lo que permite construir pruebas de hipótesis e intervalos de confianza para la respuesta media usando un estadístico t-Student. El caso de **predicción de un valor futuro** es distinto: aunque también se usa $\hat Y_0$ como predicción puntual, este no es insesgado para $Y_0$ individualmente, y el error de predicción $Y_0-\hat Y_0$ tiene una varianza mayor, pues suma la variabilidad de $\hat Y_0$ **más** la variabilidad propia del valor futuro $Y_0$ ($\sigma^2[1+x_0(X'X)^{-1}x_0']$). Esto hace que el **intervalo de predicción** sea siempre más ancho que el intervalo de confianza para la media, en el mismo punto $x_0$. Finalmente, se advierte sobre el riesgo de la **extrapolación**: no basta con que cada componente de $x_0$ esté dentro del rango individual de cada predictora, sino que $x_0$ debe pertenecer a la región de observación conjunta de los datos.

### Modelamiento matemático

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

### Explicación del modelamiento

- La diferencia clave entre los dos problemas está en **qué se está estimando**: la respuesta media (un parámetro poblacional fijo, $E[Y|x_0]$) frente a un valor individual futuro (una variable aleatoria, $Y_0$, que aún no ha ocurrido).
- Ambos usan el **mismo punto estimado** $\hat Y_0=x_0\hat\beta$, pero la **varianza del error** es distinta: para la media solo hay incertidumbre sobre $\hat\beta$; para el valor futuro se suma **además** la variabilidad natural de $Y_0$ alrededor de su media ($\sigma^2$ adicional), por eso el intervalo de predicción es siempre más ancho: $[1+x_0(X'X)^{-1}x_0']$ vs. $x_0(X'X)^{-1}x_0'$.
- $Y_0$ y $\hat Y_0$ son **estadísticamente independientes** porque el valor futuro no participó en la estimación de $\hat\beta$; esta independencia es lo que permite sumar directamente las varianzas ($V[Y_0-\hat Y_0]=V[Y_0]+V[\hat Y_0]$).
- La insesgadez de $\hat Y_0$ para la media se hereda directamente de la insesgadez de $\hat\beta$, mediante la propiedad de esperanza de transformaciones lineales ($E[Ay]=AE[y]$).
- El término $x_0(X'X)^{-1}x_0'$ (a veces llamado **leverage** del punto $x_0$) crece cuando $x_0$ se aleja del "centro" de los datos observados — esto explica matemáticamente por qué **extrapolar** (predecir fuera de la región de datos observados) genera intervalos mucho más amplios y predicciones menos confiables.

### En cortas palabras

Este tema enseña a diferenciar entre **"¿cuál es el promedio esperado de Y en este punto?"** (respuesta media, intervalo más angosto) y **"¿qué valor específico tomará Y la próxima vez?"** (pronóstico individual, intervalo más ancho), y advierte que predecir fuera del rango de datos observados (extrapolar) es riesgoso y poco confiable.

### Casos de uso y aplicación

- **Pronóstico de demanda o ventas:** predecir el valor específico de ventas del próximo mes (intervalo de predicción) vs. el promedio esperado de ventas en esas condiciones (intervalo de confianza para la media).
- **Control de calidad industrial:** estimar el rango esperado de una medición futura de un proceso bajo ciertas condiciones operativas.
- **Medicina y salud pública:** predecir un valor clínico individual de un paciente nuevo vs. estimar el valor medio esperado en un grupo con características similares.
- **Finanzas:** proyección de un indicador financiero futuro con su correspondiente banda de incertidumbre.
- **Evaluación de riesgo de extrapolación:** antes de usar el modelo para nuevas combinaciones de predictoras, verificar que estén dentro de la región conjunta observada.

### Ejemplo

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

## A1.  Indicadores de ajuste

### Descripción corta

Una observación es **influencial** si su exclusión del modelo causa cambios importantes en la ecuación de regresión ajustada, es decir, si "hala" al modelo hacia su dirección al tener un impacto notable sobre los coeficientes estimados. Estas observaciones se caracterizan por tener un valor moderadamente inusual tanto en el espacio de las predictoras (puntos de balanceo o leverage) como en la respuesta (atípicas). El análisis de influencia se realiza **después** de identificar observaciones atípicas y puntos de balanceo, evaluando si estas efectivamente alteran el ajuste del modelo. Existen tres diagnósticos principales: la **Distancia de Cook** ($D_i$), que mide la distancia cuadrática entre el estimador $\hat\beta$ obtenido con todas las observaciones y el que se obtendría al eliminar la observación $i$-ésima, considerándose influencial si $D_i>1$; el **DFFITS**, que mide cuántas desviaciones estándar se mueve el valor ajustado $\hat Y_i$ al omitir la observación $i$, considerándose influencial si $|DFFITS_i|>2\sqrt{p/n}$; y el **DFBETAS**, que mide cuánto cambia específicamente el $j$-ésimo coeficiente $\hat\beta_j$ (en unidades de desviación estándar) al omitir la observación $i$, considerándose influencial si $|DFBETAS_{j(i)}|>2/\sqrt{n}$. Estos tres indicadores pueden verse afectados tanto por un error de ajuste grande (residual atípico) como por un balanceo alto (leverage), por lo que cualquier observación señalada por estos criterios debe investigarse más a fondo antes de decidir si se excluye o se mantiene en el modelo.

### Modelamiento matemático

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

### Explicación del modelamiento

- La **Distancia de Cook** resume en un solo número el efecto **conjunto** de la observación $i$ sobre **todos** los coeficientes simultáneamente: combina el residual estudentizado al cuadrado ($r_i^2$, qué tan atípica es en $Y$) con el leverage ($h_{ii}/(1-h_{ii})$, qué tan atípica es en $X$). Una observación necesita ser inusual en **ambos** sentidos (o muy inusual en uno de ellos) para tener $D_i$ alto.
- El **DFFITS** es análogo pero mide el impacto sobre **un único valor ajustado** ($\hat Y_i$), expresado en unidades de desviación estándar — permite ver si el propio punto se "auto-predice" de forma muy distinta cuando participa vs. cuando no participa en el ajuste.
- El **DFBETAS** es el más específico de los tres: en vez de mirar el efecto global, aísla el impacto sobre **cada coeficiente individual** $\hat\beta_j$, lo cual es útil cuando interesa saber si una observación está distorsionando particularmente la pendiente de una variable predictora concreta.
- Los tres diagnósticos comparten la misma lógica de "leave-one-out" (dejar una observación fuera y comparar), pero calculada de forma eficiente mediante fórmulas algebraicas basadas en $h_{ii}$, sin necesidad de reajustar literalmente $n$ modelos distintos.
- Es importante notar que estos diagnósticos **no distinguen la causa** de la influencia: una observación puede aparecer señalada porque tiene un residual grande, porque tiene leverage alto, o por ambas razones combinadas — de ahí la recomendación de siempre investigar manualmente cualquier punto detectado, en vez de eliminarlo automáticamente.

### En cortas palabras

Este tema enseña a **identificar qué observaciones específicas están "controlando" o distorsionando el modelo ajustado**, de modo que se pueda decidir con criterio si esos puntos son errores de datos, casos legítimos pero especiales, o simplemente parte natural de la variabilidad de los datos.

### Casos de uso y aplicación

- **Auditoría de calidad de datos:** detectar posibles errores de captura o medición antes de reportar resultados de un modelo.
- **Análisis financiero y de riesgo:** identificar transacciones o clientes atípicos que distorsionan modelos de scoring o predicción de riesgo.
- **Estudios clínicos y biomédicos:** detectar pacientes con características extremas que podrían sesgar las conclusiones de un modelo de dosis-respuesta.
- **Control de procesos industriales:** identificar lotes o condiciones de operación inusuales que afectan de forma desproporcionada el modelo de calidad.
- **Validación de modelos antes de producción:** asegurar que ningún punto individual domine excesivamente las predicciones de un modelo que se usará para decisiones futuras.

### Ejemplo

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

## A2.  Validación Cruzada

### Descripción corta

Antes de utilizar los resultados de un modelo de regresión para tomar decisiones, es necesario validar su **sensibilidad y estabilidad** al ser expuesto a información distinta de la utilizada en su estimación original. La validación cruzada permite examinar si el modelo conserva su capacidad predictiva y la estructura de sus coeficientes cuando se ajusta con una submuestra distinta de los datos. El procedimiento consiste en: (1) estimar un primer modelo con todos los datos disponibles; (2) dividir la muestra en dos partes, una de **estimación** (entre 50% y 90% del total) y otra de **validación**; (3) reestimar el modelo usando únicamente la muestra de estimación y comparar sus coeficientes (magnitudes y signos) con el modelo original; (4) usar este modelo reestimado para predecir los valores de $\hat Y$ en la muestra de validación; y (5) correlacionar los valores observados $Y$ de la muestra de validación con sus respectivos $\hat Y$ estimados, obteniendo $r_{y,\hat y}$, el cual se compara con el $R^2$ del modelo original estimado con toda la muestra, para evaluar el **grado de encogimiento** (shrinkage) del poder predictivo. Opcionalmente, se puede realizar una **validación cruzada doble**, invirtiendo los roles de las muestras (la de validación pasa a ser de estimación y viceversa), para luego comparar ambos resultados y obtener una evaluación más robusta de la estabilidad del modelo.

### Modelamiento matemático

**Modelo estimado con toda la muestra (paso 1):**

\hat Y = X\hat\beta_{total}

**División de la muestra:**

n_{total} = n_{estimacion} + n_{validacion}

**Modelo reestimado solo con la muestra de estimación (paso 3):**

\hat Y = X\hat\beta_{estimacion}

**Predicción sobre la muestra de validación (paso 4):**

\hat Y_{validacion,i} = x_{validacion,i}\ \hat\beta_{estimacion}, \quad i=1,\dots,n_{validacion}

**Correlación entre valores observados y predichos en la muestra de validación (paso 5):**

r_{y,\hat y} = corr(Y_{validacion},\ \hat Y_{validacion})

**Comparación con el ajuste original:**

r_{y,\hat y}^2 \quad \text{vs.} \quad R^2_{total}

**Grado de encogimiento (shrinkage):**

\text{Encogimiento} = R^2_{total} - r_{y,\hat y}^2

### Explicación del modelamiento

- La lógica central es simple pero poderosa: un modelo que se ajusta muy bien a los datos con los que fue estimado, pero que **pierde poder predictivo** al aplicarse a datos nuevos, probablemente está **sobreajustado** (overfitting) a las particularidades de la muestra original.
- La comparación de **coeficientes** (paso 3) entre el modelo con toda la muestra y el modelo con solo la muestra de estimación evalúa si las relaciones estimadas (magnitud y signo de cada $\hat\beta_j$) son **consistentes** al cambiar la base de datos, o si son inestables y dependientes de las observaciones específicas usadas.
- La comparación entre $r_{y,\hat y}^2$ (poder predictivo en datos "nuevos") y $R^2_{total}$ (poder explicativo con todos los datos) cuantifica el **encogimiento**: cuanto mayor sea la diferencia, más evidencia hay de que el modelo original estaba capturando ruido específico de la muestra en lugar de una relación real y generalizable.
- La **validación cruzada doble** (intercambiar los roles de las dos muestras) permite obtener dos estimaciones independientes del grado de encogimiento, reduciendo la dependencia de una única partición arbitraria de los datos y dando una imagen más robusta de la estabilidad del modelo.
- Este procedimiento es conceptualmente el antecesor directo de técnicas más modernas como el **k-fold cross-validation**, donde en lugar de una sola partición se realizan múltiples particiones sistemáticas y se promedia el desempeño predictivo.

### En cortas palabras

La validación cruzada responde a la pregunta **"¿este modelo realmente sirve para predecir datos nuevos, o solo se ajusta bien a los datos con los que fue construido?"**, dividiendo los datos en una parte para estimar y otra para probar, y comparando qué tanto se mantiene el poder explicativo del modelo al pasar de una a otra.

### Casos de uso y aplicación

- **Selección de modelos:** comparar distintas especificaciones (con más o menos variables) según su estabilidad en validación cruzada, no solo su $R^2$ en la muestra completa.
- **Detección de sobreajuste:** identificar modelos que "memorizan" la muestra de entrenamiento pero generalizan mal.
- **Modelos predictivos en producción:** validar que un modelo de precios, demanda o riesgo mantenga su desempeño antes de desplegarlo con datos reales nuevos.
- **Estudios académicos y de investigación:** sustentar la robustez de los hallazgos de un modelo de regresión ante distintas particiones de los datos.
- **Comparación de algoritmos de Machine Learning:** aunque este procedimiento es clásico de la estadística, es la base conceptual de la validación cruzada usada en modelos de aprendizaje automático (train/test split, k-fold CV).

### Ejemplo

**Nombre script:** `validacion_cruzada.R`

```r
# -----------------------------------------------------
# validacion_cruzada.R
# Ejemplo: Validacion cruzada simple y doble para un
# modelo de regresion lineal multiple
# -----------------------------------------------------

set.seed(123)

# Simular datos
n <- 100
X1 <- rnorm(n, 40, 8)
X2 <- rnorm(n, 15, 4)
Y  <- 12 + 1.5 * X1 - 0.9 * X2 + rnorm(n, 0, 10)

datos <- data.frame(Y, X1, X2)

# --- Paso 1: Modelo con toda la muestra ---
modelo_total <- lm(Y ~ X1 + X2, data = datos)
R2_total <- summary(modelo_total)$r.squared
cat("R2 con toda la muestra:", R2_total, "\n")
coef(modelo_total)

# --- Paso 2: Dividir la muestra (70% estimacion, 30% validacion) ---
set.seed(123)
n_estimacion <- floor(0.7 * n)
indices_estimacion <- sample(1:n, n_estimacion)

muestra_estimacion <- datos[indices_estimacion, ]
muestra_validacion  <- datos[-indices_estimacion, ]

# --- Paso 3: Reestimar el modelo solo con la muestra de estimacion ---
modelo_estimacion <- lm(Y ~ X1 + X2, data = muestra_estimacion)
cat("\nCoeficientes modelo con toda la muestra:\n")
print(coef(modelo_total))
cat("\nCoeficientes modelo con muestra de estimacion:\n")
print(coef(modelo_estimacion))

# --- Paso 4: Predecir Y_hat para la muestra de validacion ---
Y_hat_validacion <- predict(modelo_estimacion, newdata = muestra_validacion)

# --- Paso 5: Correlacion entre Y observado y Y_hat en validacion ---
r_y_yhat <- cor(muestra_validacion$Y, Y_hat_validacion)
cat("\nCorrelacion r(y, y_hat) en validacion:", r_y_yhat, "\n")
cat("r^2 en validacion:", r_y_yhat^2, "\n")
cat("R2 original (toda la muestra):", R2_total, "\n")
cat("Encogimiento (shrinkage):", R2_total - r_y_yhat^2, "\n")

# -----------------------------------------------------
# Validacion cruzada DOBLE: invertir los roles de las muestras
# -----------------------------------------------------
modelo_estimacion2 <- lm(Y ~ X1 + X2, data = muestra_validacion)
Y_hat_validacion2  <- predict(modelo_estimacion2, newdata = muestra_estimacion)
r_y_yhat2 <- cor(muestra_estimacion$Y, Y_hat_validacion2)

cat("\n--- Validacion cruzada doble ---\n")
cat("r^2 (validacion 1):", r_y_yhat^2, "\n")
cat("r^2 (validacion 2, muestras invertidas):", r_y_yhat2^2, "\n")
```

**Interpretación esperada:** los coeficientes de `modelo_total` y `modelo_estimacion` deben ser similares en magnitud y signo, lo que sugiere estabilidad del modelo. El valor de `r_y_yhat^2` debe estar razonablemente cerca de `R2_total`; una diferencia grande (encogimiento alto) indicaría que el modelo original está sobreajustado. Al comparar los dos valores de $r^2$ en la validación cruzada doble, valores similares entre sí refuerzan la confianza en la estabilidad del modelo ante distintas particiones de los datos.

---

## V1. Variables Categóricas en el modelo de Regresión Lineal

### Descripción corta

Cuando se desea incluir variables categóricas (cualitativas) en un modelo de regresión lineal múltiple, es necesario transformarlas en **variables ficticias** (también llamadas binarias, dicotómicas o *dummy*), las cuales solo pueden tomar los valores 0 ó 1. Para una variable categórica con $k$ categorías, se requieren $(k-1)$ variables binarias, dejando siempre una categoría como **referencia o base** (aquella codificada implícitamente con ceros en todas las variables binarias). En el caso de una variable con dos categorías (ej. genotipo), se crea una única variable $D_1$ que distingue entre la categoría de referencia (valor 0) y la otra categoría (valor 1); el coeficiente $\hat\beta_1$ asociado representa el cambio promedio en la respuesta atribuible a pertenecer a la categoría codificada como 1, respecto a la de referencia. Para variables con tres o más categorías (ej. finca, con tres niveles), se requieren dos o más variables binarias simultáneamente, y R genera automáticamente estas variables dejando la primera categoría como base. Cada coeficiente asociado a una variable binaria se interpreta como el **valor promedio adicional** (positivo o negativo, según el signo) de la respuesta para esa categoría, en comparación con la categoría de referencia, manteniendo las demás condiciones constantes.

### Modelamiento matemático

**Variable binaria para 2 categorías (ejemplo genotipo):**

D_{1i} = \begin{cases} 1 & \text{si } mg=\text{GENOTIPO_2} \ 0 & \text{si } mg=\text{GENOTIPO_1} \end{cases}

**Modelo con una variable categórica de 2 categorías:**

peso_i = \beta_0 + \beta_1D_{1i} + \varepsilon_i

**Valor estimado para la categoría de referencia (D1=0):**

\hat{peso}_i = \hat\beta_0 + \hat\beta_1(0) = \hat\beta_0

**Valor estimado para la categoría codificada (D1=1):**

\hat{peso}_i = \hat\beta_0 + \hat\beta_1(1) = \hat\beta_0 + \hat\beta_1

**Modelo con una variable categórica de 3 categorías (ejemplo finca, con D2 y D3):**

peso_i = \beta_0 + \beta_2D_{2i} + \beta_3D_{3i} + \varepsilon_i

**Codificación de las variables binarias para finca:**

FINCA1 \to (D_2,D_3)=(0,0) \qquad FINCA2 \to (D_2,D_3)=(1,0) \qquad FINCA3 \to (D_2,D_3)=(0,1)

**Valor estimado para la categoría de referencia (FINCA1):**

\hat{peso}_i = \hat\beta_0

**Valor estimado para FINCA2:**

\hat{peso}_i = \hat\beta_0 + \hat\beta_2

**Valor estimado para FINCA3:**

\hat{peso}_i = \hat\beta_0 + \hat\beta_3

### Explicación del modelamiento

- La **categoría de referencia** (codificada como (0,0,…,0) en todas las variables binarias) queda "absorbida" en el intercepto $\beta_0$, que representa el valor promedio de la respuesta para esa categoría base.
- Cada coeficiente $\beta_j$ asociado a una variable binaria mide el **efecto diferencial** de pertenecer a esa categoría específica, respecto a la categoría de referencia, manteniendo todo lo demás constante — es una interpretación de "diferencia de medias" incorporada dentro del marco de regresión.
- Se usan $(k-1)$ variables binarias (nunca $k$) porque incluir una variable por cada categoría generaría **multicolinealidad perfecta** (la suma de todas las variables binarias sería siempre igual a 1, equivalente al intercepto), haciendo que $X'X$ sea singular y no invertible.
- La elección de la **categoría de referencia** es arbitraria mas no irrelevante para la interpretación: cambia el significado de cada coeficiente (siempre relativo a la base elegida), aunque no cambia las predicciones del modelo ni su ajuste global.
- En el ejemplo de `finca`, los coeficientes $D_2=9.936$ y $D_3=7.104$ (ambos significativos, $p<0.001$) indican que los árboles de FINCA2 y FINCA3 pesan en promedio más que los de FINCA1 (la base), siendo el efecto de FINCA2 el mayor de los dos.

### En cortas palabras

Este tema enseña **cómo incorporar variables cualitativas (como categorías, grupos o tipos) dentro de un modelo de regresión lineal**, convirtiéndolas en variables binarias 0/1, de forma que cada coeficiente estimado se interprete como la diferencia promedio de la respuesta entre esa categoría y una categoría base de referencia.

### Casos de uso y aplicación

- **Estudios agrícolas y biológicos:** comparar rendimiento, peso o crecimiento entre distintas variedades, genotipos o ubicaciones (fincas, parcelas).
- **Estudios de mercado:** incluir región, canal de venta o segmento de cliente como predictoras categóricas del gasto o las ventas.
- **Recursos humanos:** modelar el salario en función de nivel educativo, departamento o tipo de contrato.
- **Salud pública:** incluir grupo de tratamiento, sexo o región geográfica como predictoras categóricas de un desenlace clínico.
- **Cualquier modelo con factores de agrupación:** siempre que se desee comparar el efecto promedio entre grupos dentro de un modelo de regresión múltiple.

### Ejemplo

**Nombre script:** `variables_categoricas_mrlm.R`

```r
# -----------------------------------------------------
# variables_categoricas_mrlm.R
# Ejemplo: Inclusion de variables categoricas (dummy)
# en un modelo de regresion lineal multiple
# -----------------------------------------------------

set.seed(50)

# Simular datos: variable categorica 'finca' con 3 niveles
n <- 90
finca <- factor(rep(c("FINCA_1", "FINCA_2", "FINCA_3"), each = n/3))

# Simular peso con efectos diferenciales por finca
peso <- ifelse(finca == "FINCA_1", rnorm(n, 13, 5),
        ifelse(finca == "FINCA_2", rnorm(n, 23, 5),
                                    rnorm(n, 20, 5)))

datos <- data.frame(peso, finca)

# --- R genera automaticamente las variables dummy (referencia: FINCA_1) ---
modelo <- lm(peso ~ finca, data = datos)
summary(modelo)

# --- Ver como R codifico las variables dummy internamente ---
contrasts(datos$finca)

# --- Construccion MANUAL de las variables binarias (equivalente) ---
datos$D2 <- ifelse(datos$finca == "FINCA_2", 1, 0)
datos$D3 <- ifelse(datos$finca == "FINCA_3", 1, 0)

modelo_manual <- lm(peso ~ D2 + D3, data = datos)
summary(modelo_manual)

# --- Verificar que ambos modelos dan los mismos coeficientes ---
coef(modelo)
coef(modelo_manual)

# --- Cambiar la categoria de referencia (ej. a FINCA_2) ---
datos$finca_releveled <- relevel(datos$finca, ref = "FINCA_2")
modelo_releveled <- lm(peso ~ finca_releveled, data = datos)
summary(modelo_releveled)
```

**Interpretación esperada:** los coeficientes de `modelo` (usando el factor `finca` directamente) y `modelo_manual` (usando las variables `D2` y `D3` construidas a mano) deben ser **idénticos**, confirmando que R genera internamente la misma codificación dummy. Al cambiar la categoría de referencia con `relevel()`, el intercepto y los coeficientes cambiarán de valor (porque ahora representan diferencias respecto a FINCA_2), pero las predicciones del modelo para cada finca seguirán siendo las mismas que en el modelo original.

---

## M1. Multicolinealidad (Definición, Causas y Efectos)

### Descripción corta

La multicolinealidad es un problema común en la regresión lineal múltiple que surge cuando las variables predictoras no son independientes entre sí, sino que están interrelacionadas, dificultando determinar la **contribución individual** de cada variable en la explicación de la respuesta. A medida que la correlación entre predictoras se intensifica, la precisión de las estimaciones de los coeficientes se deteriora, complicando su interpretación y potencialmente sesgando los resultados. Ejemplos típicos incluyen el área y el número de habitaciones de una vivienda (a mayor área, más habitaciones), o las horas de estudio y las calificaciones previas de un estudiante — en ambos casos, dos predictoras capturan información parcialmente redundante. Los efectos prácticos de la multicolinealidad son: coeficientes de regresión difíciles de interpretar, **intervalos de confianza más amplios** y **pruebas de significancia menos confiables** (pudiendo mostrar variables no significativas individualmente aunque el modelo en conjunto sea altamente explicativo). Existen dos tipos: la **multicolinealidad exacta**, donde una predictora es una combinación lineal perfecta de otra(s) (ej. $X_2=2X_1$), lo que hace que la matriz de diseño $X$ no sea de rango completo y el sistema de ecuaciones normales no tenga solución única; y la **multicolinealidad aproximada**, mucho más común en la práctica, donde existe alta correlación (pero no perfecta) entre predictoras, generando coeficientes con alta variabilidad y menor confiabilidad, sin impedir matemáticamente la estimación. Para abordar este problema se recomienda el análisis de correlación entre predictoras y, de ser necesario, técnicas como reducción de dimensionalidad (PCA) o la eliminación de una de las variables altamente correlacionadas.

### Modelamiento matemático

**Caso de multicolinealidad exacta (relación lineal perfecta entre predictoras):**

X_2 = 2X_1

**Sistema matricial del modelo:**

Y = X\beta + \varepsilon

**Condición de rango completo requerida para estimación (violada en multicolinealidad exacta):**

rango(X) < p \quad \Rightarrow \quad X'X \text{ no es invertible}

**Consecuencia sobre las ecuaciones normales (sin solución única):**

X'X\hat\beta = X'y \quad \text{no tiene solución única si } \det(X'X)=0

**Efecto sobre la varianza de los coeficientes (multicolinealidad aproximada):**

V(\hat\beta) = \sigma^2(X'X)^{-1}

A medida que aumenta la correlación entre predictoras, los elementos de $(X'X)^{-1}$ (y por tanto las varianzas $V(\hat\beta_j)$) se inflan considerablemente, aunque $(X'X)^{-1}$ siga existiendo.

### Explicación del modelamiento

- En la **multicolinealidad exacta**, la dependencia lineal perfecta entre columnas de $X$ hace que $\det(X'X)=0$, es decir, $X'X$ es una **matriz singular** (concepto revisado en álgebra lineal) y por tanto no invertible: el estimador $\hat\beta=(X'X)^{-1}X'y$ simplemente **no puede calcularse**, porque existen infinitas combinaciones de coeficientes que ajustan igual de bien los datos.
- En la **multicolinealidad aproximada**, $X'X$ sigue siendo invertible (el determinante no es exactamente cero), pero se acerca a la singularidad: esto hace que $(X'X)^{-1}$ tenga elementos muy grandes en su diagonal, **inflando la varianza** de los estimadores $\hat\beta_j$ sin afectar su insesgadez.
- Esta inflación de varianza explica por qué, en presencia de multicolinealidad, es común observar un modelo con **$R^2$ alto y significativo en conjunto** (prueba F global), pero con **coeficientes individuales no significativos** (pruebas t con p-valores altos) — el modelo predice bien, pero no logra "separar" el efecto específico de cada predictora correlacionada.
- Geométricamente, cuando dos predictoras están muy correlacionadas, es difícil para el algoritmo de mínimos cuadrados determinar "quién" de las dos variables es responsable de explicar la variación en $Y$, y pequeños cambios en los datos pueden generar grandes cambios en la distribución del "crédito" (coeficientes) entre ambas variables.

### En cortas palabras

La multicolinealidad ocurre cuando las variables predictoras de un modelo están correlacionadas entre sí, lo cual hace que sea difícil saber **cuánto aporta cada variable por separado** a la explicación de la respuesta, generando coeficientes inestables y poco confiables aunque el modelo en su conjunto siga siendo útil para predecir.

### Casos de uso y aplicación

- **Modelos inmobiliarios:** área construida y número de habitaciones suelen estar correlacionadas.
- **Modelos educativos:** horas de estudio y calificaciones previas pueden capturar información redundante sobre el desempeño académico.
- **Modelos financieros:** múltiples indicadores macroeconómicos (inflación, tasa de interés, tipo de cambio) frecuentemente se mueven juntos.
- **Modelos de marketing:** inversión en distintos canales publicitarios (TV, digital, radio) puede estar correlacionada si las campañas se ejecutan de forma simultánea.
- **Diagnóstico previo a cualquier regresión múltiple:** revisar la matriz de correlaciones entre predictoras antes de interpretar coeficientes individuales, como paso estándar de buenas prácticas.

### Ejemplo

**Nombre script:** `multicolinealidad_concepto.R`

```r
# -----------------------------------------------------
# multicolinealidad_concepto.R
# Ejemplo: Ilustracion de multicolinealidad exacta
# y multicolinealidad aproximada
# -----------------------------------------------------

set.seed(77)

n <- 60

# -----------------------------------------------------
# CASO 1: Multicolinealidad EXACTA (X2 = 2*X1)
# -----------------------------------------------------
X1 <- rnorm(n, 50, 10)
X2 <- 2 * X1   # relacion lineal perfecta
Y  <- 20 + 1.5 * X1 + rnorm(n, 0, 5)

datos_exacta <- data.frame(Y, X1, X2)

# Intentar ajustar el modelo con ambas variables
modelo_exacto <- lm(Y ~ X1 + X2, data = datos_exacta)
summary(modelo_exacto)
# R detecta la dependencia y descarta X2 automaticamente (coeficiente NA)

# Verificacion algebraica: determinante de X'X
X <- cbind(1, X1, X2)
det(t(X) %*% X)  # cercano o igual a cero -> matriz singular

# -----------------------------------------------------
# CASO 2: Multicolinealidad APROXIMADA (alta correlacion, no perfecta)
# -----------------------------------------------------
X1b <- rnorm(n, 50, 10)
X2b <- 0.9 * X1b + rnorm(n, 0, 3)   # altamente correlacionada, no exacta
Yb  <- 20 + 1.5 * X1b + 0.5 * X2b + rnorm(n, 0, 5)

datos_aprox <- data.frame(Y = Yb, X1 = X1b, X2 = X2b)

cor(datos_aprox$X1, datos_aprox$X2)  # correlacion alta, ej. > 0.9

modelo_aprox <- lm(Y ~ X1 + X2, data = datos_aprox)
summary(modelo_aprox)
# Es posible que ninguno de los dos coeficientes sea individualmente
# significativo, a pesar de que el modelo en conjunto (prueba F) si lo sea

# Comparacion: modelo con una sola variable (sin colinealidad)
modelo_simple <- lm(Y ~ X1, data = datos_aprox)
summary(modelo_simple)
```

**Interpretación esperada:** en el **caso 1**, R mostrará un coeficiente `NA` para `X2` (o un error de rango deficiente), evidenciando que la multicolinealidad exacta impide estimar el modelo completo. En el **caso 2**, `cor(X1, X2)` mostrará una correlación alta (pero no 1), y es probable que en `summary(modelo_aprox)` ninguno de los coeficientes de `X1` o `X2` resulte individualmente significativo (p-valor alto), a pesar de que la prueba F global del modelo sí sea significativa — ilustrando el efecto clásico de la multicolinealidad aproximada sobre la inferencia individual.

---

## M2. Causas y Efectos

### Descripción corta

Este tema profundiza en el **origen** de la multicolinealidad y en sus **manifestaciones prácticas** dentro del modelo de regresión. Entre las causas más comunes están: la correlación natural entre variables predictoras que capturan información similar (ej. área construida y número de habitaciones); la inclusión de variables derivadas o calculadas a partir de otras ya presentes en el modelo (ej. IMC calculado a partir de altura y peso); variables categóricas relacionadas entre sí (regiones o categorías similares); el sobreajuste por incluir demasiadas predictoras respecto al número de observaciones disponibles; variables que miden conceptos muy similares (distintas medidas de ingreso); y errores de medición que generan correlaciones aparentes entre variables sin relación causal real. En cuanto a los **efectos**, el más importante es la **inflación de las varianzas** de los estimadores, cuantificable a través del término $c_{jj}^*=1/(1-R_j^2)$, donde $R_j^2$ es el coeficiente de determinación de regresar la variable $X_j$ sobre las demás predictoras del modelo — cuanto más "explicable" es una predictora por las otras, mayor es la inflación de su varianza. Otro efecto es la obtención de coeficientes $\hat\beta_j$ muy grandes en valor absoluto, relacionado con una **traza grande** de la matriz $(X'X)^{-1}$ (suma de los inversos de los valores propios de $X'X$), lo que indica mayor distancia entre el estimador y el verdadero valor poblacional. También pueden aparecer **coeficientes con signo contrario al esperado** teóricamente, y el fenómeno clásico de una **regresión globalmente significativa** (prueba F) pero con **ningún coeficiente individualmente significativo** (pruebas t), evidenciando que el modelo predice bien en conjunto pero no logra aislar el efecto específico de cada predictora correlacionada.

### Modelamiento matemático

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

### Explicación del modelamiento

- El término $c_{jj}^*=1/(1-R_j^2)$ es, en esencia, el **Factor de Inflación de Varianza (VIF)** presentado de forma explícita: si $X_j$ puede explicarse casi perfectamente por las demás predictoras ($R_j^2\to1$), entonces $c_{jj}^*\to\infty$, y la varianza del estimador correspondiente se dispara. Esto formaliza matemáticamente por qué la multicolinealidad "infla" la incertidumbre sobre los coeficientes.
- La **traza de $(X'X)^{-1}$** conecta el problema con los **valores propios (eigenvalores)** de $X'X$: cuando hay multicolinealidad, algunos valores propios $\lambda_j$ se vuelven muy pequeños (cercanos a cero, reflejando casi-singularidad), lo que hace que $1/\lambda_j$ sea muy grande y dispare la traza total — este es el fundamento matemático detrás del diagnóstico por **índice de condición**, que se explorará en el tema de diagnóstico.
- Los **coeficientes con signo contrario al esperado** ocurren porque, en presencia de alta correlación entre predictoras, el algoritmo de MCO "reparte" de forma inestable el efecto total entre las variables correlacionadas; pequeñas perturbaciones en los datos pueden hacer que ese reparto cambie drásticamente, incluso invirtiendo signos.
- El patrón de **"F significativa, pero ningún t individual significativo"** es quizás el síntoma más reconocible en la práctica: el conjunto de predictoras correlacionadas sí aporta poder explicativo conjunto, pero individualmente sus errores estándar son tan grandes (por la inflación de varianza) que ningún coeficiente supera el umbral de significancia por separado.
- Entender las **causas** (más que solo los síntomas) permite prevenir la multicolinealidad desde el diseño del modelo: evitar incluir variables redundantes o derivadas de otras ya presentes, y ser cauteloso con el número de predictoras relativo al tamaño de muestra.

### En cortas palabras

Este tema explica **por qué aparece la multicolinealidad** (variables redundantes, derivadas, o demasiadas predictoras para pocos datos) y **cómo se manifiesta matemáticamente** en el modelo: varianzas infladas, coeficientes inestables o con signo contrario al esperado, y la paradoja de un modelo significativo en conjunto pero sin variables individualmente significativas.

### Casos de uso y aplicación

- **Diseño de modelos predictivos:** anticipar y evitar la inclusión de variables redundantes o derivadas antes de ajustar el modelo.
- **Auditoría de modelos ya ajustados:** explicar por qué un modelo tiene $R^2$ alto pero coeficientes no significativos, y descartar que sea un problema de especificación distinto a multicolinealidad.
- **Ingeniería de características (feature engineering) en ciencia de datos:** decidir qué variables derivadas incluir sin generar redundancia excesiva.
- **Estudios con variables similares (ej. finanzas, salud):** identificar cuándo múltiples indicadores están midiendo esencialmente el mismo concepto subyacente.
- **Justificación técnica para aplicar VIF o análisis de valores propios:** este marco matemático es la base conceptual de los diagnósticos formales de multicolinealidad (tema siguiente).

### Ejemplo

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

## M3. Diagnóstico

### Descripción corta

Existen varios diagnósticos formales para detectar multicolinealidad en un modelo de regresión. El primero es examinar la **matriz de correlaciones** entre predictoras ($COR(X_j,X_k)$), útil cuando la dependencia casi lineal involucra solo dos variables, aunque correlaciones bivariadas bajas no descartan multicolinealidad si la dependencia involucra tres o más variables simultáneamente. El diagnóstico más utilizado en la práctica es el **Factor de Inflación de Varianza** ($VIF_j$), calculado como $1/(1-R_j^2)$, donde $R_j^2$ proviene de regresar $X_j$ sobre las demás predictoras; se considera que no hay problema si $VIF_j\leq5$, moderado si está entre 5 y 10, y grave si supera 10. Un enfoque más profundo es el **análisis de valores propios** de $X'X$, que evalúa si existen valores propios cercanos a cero (indicando casi-singularidad). De ahí se derivan el **número de condición** $\kappa=\lambda_{max}/\lambda_{min}$ (evaluado en R como $\sqrt\kappa$, con umbrales 10 y 31.62 para clasificar el problema como inexistente, moderado o grave) y el **índice de condición** $\kappa_j=\lambda_{max}/\lambda_j$ para cada valor propio individual, que identifica cuántas dependencias casi lineales distintas existen entre las predictoras. Finalmente, las **proporciones de descomposición de varianza** ($\pi_{ij}$) indican qué proporción de la varianza de cada $\hat\beta_j$ se debe a cada valor propio; cuando dos o más coeficientes tienen proporciones altas ($\pi_{ij}>0.5$) asociadas al mismo valor propio pequeño, esto identifica específicamente **cuáles** variables están involucradas en la relación casi lineal, complementando lo que el índice de condición solo detecta de forma global.

### Modelamiento matemático

**Matriz de correlaciones entre predictoras:**

COR(X)_{jk} = COR(X_j,X_k)

**Factor de Inflación de Varianza:**

VIF_j = c_{jj}^* = \frac{1}{1-R_j^2}, \quad j=1,\dots,k

**Criterio de diagnóstico VIF:**

VIF_j\leq5 \text{ (sin problema)} \quad|\quad 5<VIF_j\leq10 \text{ (moderado)} \quad|\quad VIF_j>10 \text{ (grave)}

**Número de condición:**

\kappa = \frac{\lambda_{max}}{\lambda_{min}}

**Criterio de diagnóstico (número de condición, en raíz cuadrada):**

\sqrt\kappa\leq10 \text{ (sin problema)} \quad|\quad 10<\sqrt\kappa\leq31.62 \text{ (moderado)} \quad|\quad \sqrt\kappa>31.62 \text{ (grave)}

**Índice de condición (por cada valor propio):**

\kappa_j = \frac{\lambda_{max}}{\lambda_j}, \quad j=1,\dots,p

**Criterio de diagnóstico (índice de condición):**

\sqrt{\kappa_j}\leq10\ \forall j \text{ (sin problema)} \quad|\quad 10<\sqrt{\kappa_j}\leq31.62 \text{ para algún } j \text{ (moderado)} \quad|\quad \sqrt{\kappa_j}>31.62 \text{ para algún } j \text{ (grave)}

**Proporciones de descomposición de varianza:**

\pi_{ij} = \text{proporción de la varianza de } \hat\beta_j \text{ debida al i-ésimo valor propio de } X'X

**Criterio de identificación de variables involucradas:**

\pi_{ij}>0.5 \text{ para dos o más coeficientes asociados al mismo valor propio pequeño} \Rightarrow \text{evidencia de multicolinealidad entre esas variables}

### Explicación del modelamiento

- La **matriz de correlaciones** es el diagnóstico más simple e intuitivo, pero **insuficiente**: solo detecta relaciones lineales entre pares de variables, y no capta dependencias más complejas que involucren tres o más predictoras simultáneamente (multicolinealidad "oculta").
- El **VIF** es la traducción directa del término $c_{jj}^*$ visto en la sección de causas/efectos: cuantifica cuánto se infla la varianza de $\hat\beta_j$ específicamente por la correlación de $X_j$ con las demás predictoras, siendo el diagnóstico más usado por su interpretación directa variable por variable.
- El **número de condición** y el **índice de condición** están basados en los **valores propios (eigenvalores)** de $X'X$: cuando hay multicolinealidad, algunos valores propios se acercan a cero, haciendo que la razón $\lambda_{max}/\lambda_j$ se dispare. El número de condición usa solo el valor propio más pequeño (visión global), mientras que el índice de condición evalúa **cada valor propio por separado**, permitiendo detectar si existe **más de una** relación casi lineal simultánea entre las predictoras (cada valor propio pequeño señala una dependencia distinta).
- Las **proporciones de descomposición de varianza** son el complemento necesario al índice de condición: mientras este último dice "existe un problema asociado a este valor propio", las proporciones $\pi_{ij}$ dicen **cuáles coeficientes específicos** están siendo afectados por ese valor propio pequeño, permitiendo identificar exactamente qué variables están involucradas en la relación de dependencia.
- En conjunto, estos diagnósticos forman una **secuencia de profundidad creciente**: la matriz de correlaciones da una primera alerta simple, el VIF cuantifica el efecto por variable, y el análisis de valores propios (número/índice de condición + proporciones de varianza) ofrece el diagnóstico más completo, capaz de detectar relaciones complejas entre múltiples variables y señalar específicamente cuáles están involucradas.

### En cortas palabras

Este tema enseña **las distintas herramientas formales para detectar, cuantificar e identificar** qué variables predictoras están generando multicolinealidad en un modelo, desde el diagnóstico más simple (correlaciones) hasta el más completo (descomposición de valores propios), permitiendo decidir con evidencia si es necesario corregir el modelo.

### Casos de uso y aplicación

- **Validación previa a la interpretación de un modelo:** calcular VIF de forma rutinaria antes de interpretar coeficientes individuales.
- **Selección de variables:** usar el VIF o el índice de condición para decidir qué variable eliminar cuando dos o más están altamente correlacionadas.
- **Modelos con muchas predictoras (alta dimensionalidad):** el análisis de valores propios es especialmente útil para detectar dependencias complejas entre múltiples variables simultáneamente, no visibles en la matriz de correlaciones simple.
- **Auditoría técnica de modelos econométricos:** reportar VIF e índices de condición como parte del control de calidad de un modelo antes de publicarlo o usarlo en decisiones.
- **Ciencia de datos aplicada:** como paso estándar de preprocesamiento antes de ajustar modelos de regresión lineal con muchas variables (ej. modelos de precios, scoring crediticio).

### Ejemplo

**Nombre script:** `diagnostico_multicolinealidad.R`

```r
# -----------------------------------------------------
# diagnostico_multicolinealidad.R
# Ejemplo: Diagnostico completo de multicolinealidad
# (correlaciones, VIF, numero e indice de condicion,
# proporciones de descomposicion de varianza)
# -----------------------------------------------------

# install.packages(c("car", "mctest"))  # si no estan instalados
library(car)
library(mctest)

set.seed(88)

n <- 100
X1 <- rnorm(n, 50, 10)
X2 <- 0.95 * X1 + rnorm(n, 0, 2)   # altamente correlacionada con X1
X3 <- rnorm(n, 30, 8)              # independiente

Y <- 20 + 1.2 * X1 + 0.8 * X2 + 0.5 * X3 + rnorm(n, 0, 6)

datos <- data.frame(Y, X1, X2, X3)
modelo <- lm(Y ~ X1 + X2 + X3, data = datos)
summary(modelo)

# --- 1. Matriz de correlaciones entre predictoras ---
cor(datos[, c("X1", "X2", "X3")])

# --- 2. Factores de Inflacion de Varianza (VIF) ---
vif(modelo)

# --- 3. Numero de condicion e indice de condicion ---
X <- model.matrix(modelo)[, -1]  # excluye el intercepto
X_centrado <- scale(X, center = TRUE, scale = FALSE)  # datos centrados

XtX <- t(X_centrado) %*% X_centrado
valores_propios <- eigen(XtX)$values
print(valores_propios)

# Numero de condicion (kappa) - usando el valor propio max y min
kappa_val <- sqrt(max(valores_propios) / min(valores_propios))
cat("Numero de condicion (sqrt kappa):", kappa_val, "\n")

# Indice de condicion para cada valor propio
indices_condicion <- sqrt(max(valores_propios) / valores_propios)
print(indices_condicion)

# --- 4. Proporciones de descomposicion de varianza ---
# Usando el paquete mctest para el diagnostico completo
mctest::eigprop(modelo)
```

**Interpretación esperada:** se espera que `vif(modelo)` muestre valores altos (probablemente >10) para `X1` y `X2`, confirmando multicolinealidad grave entre ellas, mientras que `X3` debería tener un VIF cercano a 1. El `indices_condicion` debería mostrar al menos un valor con $\sqrt{\kappa_j}>31.62$, y la salida de `eigprop()` debería mostrar proporciones altas ($\pi_{ij}>0.5$) compartidas entre `X1` y `X2` en el mismo valor propio pequeño, confirmando e identificando específicamente cuáles variables están generando el problema.

---

## M4. Alternativas para la Multicolinealidad

### Descripción corta

Una vez diagnosticada la multicolinealidad, existen varias estrategias para manejarla. La más directa es la **eliminación de variables** altamente correlacionadas, aunque puede introducir sesgo si no se hace con criterio teórico. La **transformación de variables** (logaritmos, raíces cuadradas) puede reducir la correlación cuando la relación entre predictoras es no lineal. El **Análisis de Componentes Principales (PCA)** transforma las variables originales en un conjunto de componentes no correlacionados, eliminando la multicolinealidad por construcción, aunque a costa de la interpretabilidad directa en términos de las variables originales. Otra opción es **crear índices o variables suma** que combinen la información de variables correlacionadas en una sola (común en variables financieras). La **validación cruzada** permite evaluar si la multicolinealidad está afectando realmente el desempeño predictivo del modelo en datos no vistos. El análisis de **VIF** sirve tanto para diagnosticar como para guiar decisiones sobre qué variables intervenir. Finalmente, las técnicas de **regularización** — **Ridge** y **Lasso** — abordan el problema directamente en la estimación: ambas penalizan la magnitud de los coeficientes mediante un hiperparámetro $\lambda$, reduciendo la inestabilidad causada por la multicolinealidad. Ridge penaliza la suma de los coeficientes al cuadrado (reduce su magnitud sin llevarlos a cero), mientras que Lasso penaliza la suma de los valores absolutos, lo cual puede llevar algunos coeficientes exactamente a cero, logrando selección automática de variables y un modelo más simple.

### Modelamiento matemático

**Regresión Ridge (penalización L2):**

y = \beta_0 + \beta_1x_1 + \beta_2x_2 + \cdots + \beta_px_p + \lambda\sum_{i=1}^{p}\beta_i^2

**Regresión Lasso (penalización L1):**

y = \beta_0 + \beta_1x_1 + \beta_2x_2 + \cdots + \beta_px_p + \lambda\sum_{i=1}^{p}|\beta_i|

### Explicación del modelamiento

- En ambos casos, el término de penalización se suma a la función de costo que se minimiza (la suma de cuadrados del error), de modo que el algoritmo ya no solo busca minimizar el error de ajuste, sino también **mantener los coeficientes pequeños**, lo cual reduce directamente el efecto de la inflación de varianza causada por la multicolinealidad.
- El hiperparámetro $\lambda$ controla la **intensidad de la penalización**: con $\lambda=0$ ambos métodos se reducen a MCO ordinario; a medida que $\lambda$ aumenta, los coeficientes se "encogen" cada vez más hacia cero.
- La diferencia clave entre Ridge y Lasso está en la **forma geométrica de la penalización**: Ridge (penalización cuadrática) reduce los coeficientes de forma suave sin eliminarlos, útil cuando se cree que todas las variables aportan algo de información; Lasso (penalización de valor absoluto) puede llevar coeficientes exactamente a **cero**, realizando así una selección automática de variables — útil cuando se sospecha que solo un subconjunto de predictoras es realmente relevante.
- Estas técnicas de regularización son particularmente valiosas cuando la eliminación manual de variables no es deseable (por ejemplo, cuando todas las variables tienen justificación teórica), permitiendo mantenerlas en el modelo mientras se controla su inestabilidad.
- El PCA, a diferencia de la regularización, no penaliza los coeficientes sino que **transforma el espacio de predictoras** en componentes ortogonales (no correlacionados por construcción), eliminando estructuralmente la fuente del problema, aunque sacrificando la interpretación directa de cada coeficiente en términos de las variables originales.

### En cortas palabras

Este tema resume las **distintas estrategias disponibles para corregir o mitigar la multicolinealidad** una vez detectada: desde soluciones simples (eliminar o combinar variables) hasta técnicas más sofisticadas (PCA, Ridge, Lasso) que preservan más información pero requieren mayor sofisticación estadística e interpretativa.

### Casos de uso y aplicación

- **Modelos financieros:** crear índices compuestos a partir de múltiples indicadores de estados financieros altamente correlacionados.
- **Modelos con muchas predictoras (alta dimensionalidad):** usar PCA o Lasso cuando el número de variables es grande y varias están correlacionadas entre sí.
- **Modelos predictivos en producción (Machine Learning):** Ridge y Lasso son ampliamente usados como técnicas estándar de regularización para mejorar la generalización del modelo.
- **Investigación aplicada con variables teóricamente relevantes:** usar Ridge cuando se desea mantener todas las variables por justificación teórica, en lugar de eliminarlas.
- **Selección automática de variables:** usar Lasso como herramienta de selección cuando no hay claridad teórica previa sobre qué variables mantener.

### Ejemplo

**Nombre script:** `alternativas_multicolinealidad.R`

```r
# -----------------------------------------------------
# alternativas_multicolinealidad.R
# Ejemplo: Comparacion de MCO, Ridge y Lasso ante
# la presencia de multicolinealidad
# -----------------------------------------------------

# install.packages("glmnet")  # si no esta instalado
library(glmnet)

set.seed(88)

n <- 100
X1 <- rnorm(n, 50, 10)
X2 <- 0.95 * X1 + rnorm(n, 0, 2)   # altamente correlacionada con X1
X3 <- rnorm(n, 30, 8)              # independiente

Y <- 20 + 1.2 * X1 + 0.8 * X2 + 0.5 * X3 + rnorm(n, 0, 6)

datos <- data.frame(Y, X1, X2, X3)

# --- Modelo MCO (referencia) ---
modelo_mco <- lm(Y ~ X1 + X2 + X3, data = datos)
coef(modelo_mco)

# --- Preparar matrices para glmnet ---
X_matriz <- as.matrix(datos[, c("X1", "X2", "X3")])
Y_vector <- datos$Y

# --- Regresion Ridge (alpha = 0) ---
modelo_ridge <- glmnet(X_matriz, Y_vector, alpha = 0)

# Seleccionar el mejor lambda via validacion cruzada
cv_ridge <- cv.glmnet(X_matriz, Y_vector, alpha = 0)
lambda_optimo_ridge <- cv_ridge$lambda.min
coef(cv_ridge, s = lambda_optimo_ridge)

# --- Regresion Lasso (alpha = 1) ---
modelo_lasso <- glmnet(X_matriz, Y_vector, alpha = 1)

cv_lasso <- cv.glmnet(X_matriz, Y_vector, alpha = 1)
lambda_optimo_lasso <- cv_lasso$lambda.min
coef(cv_lasso, s = lambda_optimo_lasso)

# --- Comparacion de coeficientes: MCO vs Ridge vs Lasso ---
cat("Coeficientes MCO:\n")
print(coef(modelo_mco))

cat("\nCoeficientes Ridge (lambda optimo):\n")
print(coef(cv_ridge, s = lambda_optimo_ridge))

cat("\nCoeficientes Lasso (lambda optimo):\n")
print(coef(cv_lasso, s = lambda_optimo_lasso))
```

**Interpretación esperada:** en `modelo_mco`, los coeficientes de `X1` y `X2` (altamente correlacionadas) probablemente sean inestables o poco significativos. En **Ridge**, ambos coeficientes deberían reducirse en magnitud mostrando mayor estabilidad, sin llegar a cero. En **Lasso**, es posible que uno de los dos coeficientes (`X1` o `X2`) se reduzca exactamente a **cero**, realizando selección automática de variables y dejando en el modelo solo la que aporta información más relevante.
