# 02 · C2. Correlación y Análisis de Asociaciones

**Curso:** Modelos Estadísticos para la toma de decisiones
**Unidad:** 2 — Modelo de Regresión Lineal Múltiple
**Fuente original:** sección `C2` de `full_context.md`

---

## Descripción corta

La correlación es un concepto fundamental en ciencia de datos que permite medir el grado de asociación entre un par de variables, identificando patrones, tendencias y relaciones en un conjunto de datos. Su magnitud es numérica y el coeficiente adecuado depende del tipo y escala de medición de las variables: Pearson (relación lineal entre variables continuas), Spearman (basado en rangos, útil para escalas de intervalo o datos de cuestionarios), Kendall (concordancia entre clasificaciones), Correlación Parcial (asociación entre dos variables controlando el efecto de otras), Coeficiente de Concordancia (acuerdo entre evaluadores sobre variables categóricas), Coeficiente de Asociación (dependencia en tablas de contingencia) y el coeficiente de Goodman y Kruskal (fuerza y dirección entre variables categóricas ordinales). Antes de ajustar un modelo de regresión, es recomendable explorar gráficamente la naturaleza y fuerza de las asociaciones mediante una matriz de gráficas de dispersión, que permite visualizar si las predictoras se relacionan linealmente con la respuesta y entre sí. Se espera que entre las variables predictoras no existan correlaciones lineales fuertes (ρ=0), ya que de lo contrario se genera información redundante y un problema de **multicolinealidad**, el cual puede afectar la estimación del modelo y su inferencia posterior.

## Modelamiento matemático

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

## Explicación del modelamiento

- El coeficiente $\hat{\rho}$ cuantifica la **fuerza y dirección** de la relación lineal entre dos variables: cercano a 1 indica relación positiva fuerte, cercano a -1 relación negativa fuerte, y cercano a 0 ausencia de relación lineal.
- La **matriz de correlaciones** resume en una tabla los coeficientes entre la variable respuesta y cada predictora, y también entre todas las predictoras entre sí.
- La **prueba de hipótesis** ($H_0: \rho=0$) determina si la correlación observada es estadísticamente significativa o podría deberse al azar.
- Cuando dos variables predictoras están fuertemente correlacionadas entre sí (como en el ejemplo edad vs. antigüedad, $\hat{\rho}=0.872)$, aportan información redundante al modelo, generando **multicolinealidad**, lo cual puede inflar la varianza de los coeficientes estimados y dificultar su interpretación.
- Si la relación es perfecta ($X_1 = aX_2$), el método de Mínimos Cuadrados Ordinarios (MCO) **no tiene solución matemática** (multicolinealidad perfecta).

## En cortas palabras

<aside>
💡

La correlación sirve para **detectar y medir qué tan relacionadas están dos variables entre sí**, tanto para explorar relaciones con la variable respuesta como para anticipar problemas de redundancia (multicolinealidad) entre las variables predictoras antes de ajustar un modelo.

</aside>

## Casos de uso y aplicación

- **Análisis exploratorio de datos (EDA):** identificar qué variables predictoras están más asociadas a la variable respuesta antes de construir un modelo.
- **Diagnóstico de multicolinealidad:** detectar predictoras redundantes (ej. edad y antigüedad) antes de incluirlas juntas en un modelo de regresión.
- **Recursos Humanos:** analizar relación entre ausentismo laboral, edad, antigüedad y salario para diseñar políticas de retención.
- **Estudios de mercado:** medir asociación entre variables de comportamiento del consumidor.
- **Validación de encuestas:** usar Spearman o Kendall para evaluar consistencia entre preguntas o evaluadores.

## Ejemplo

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

## Interpretación del gráfico de dispersión (`pairs(datos)`)

- **ausen vs edad:** se observa una tendencia decreciente clara — a mayor edad, menor ausentismo. Relación negativa moderada-fuerte.
- **ausen vs antg:** también decreciente, similar a la relación con edad — empleados más antiguos faltan menos.
- **ausen vs sala:** relación negativa más difusa, con más dispersión (menos clara que las anteriores).
- **edad vs antg:** este es el patrón más marcado del gráfico — una nube de puntos que sigue casi una línea recta ascendente. Esto **confirma visualmente la multicolinealidad** que ya habías detectado con la matriz de correlación ($\hat\rho \approx 0.7$–$0.8$ dependiendo de tu simulación).
- **edad vs sala** y **antg vs sala:** relación positiva pero con bastante dispersión, más débil que la anterior.

## Conclusión práctica

El patrón visual confirma lo que arroja la matriz numérica: **edad y antigüedad están altamente correlacionadas**, por lo que incluir ambas simultáneamente como predictoras en un modelo de regresión múltiple generaría redundancia de información y problemas de multicolinealidad (inflación de varianza en los coeficientes, coeficientes inestables o con signos contraintuitivos).

**Recomendación:** para un modelo posterior, considera usar solo una de las dos variables (edad **o** antigüedad), o aplicar una técnica de reducción de dimensionalidad / regularización (ej. Ridge) si necesitas conservar ambas.

---
