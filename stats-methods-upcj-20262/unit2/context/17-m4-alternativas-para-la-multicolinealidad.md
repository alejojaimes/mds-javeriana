# 17 · M4. Alternativas para la Multicolinealidad

**Curso:** Modelos Estadísticos para la toma de decisiones
**Unidad:** 2 — Modelo de Regresión Lineal Múltiple
**Fuente original:** sección `M4` de `full_context.md`

---

## Descripción corta

Una vez diagnosticada la multicolinealidad, existen varias estrategias para manejarla. La más directa es la **eliminación de variables** altamente correlacionadas, aunque puede introducir sesgo si no se hace con criterio teórico. La **transformación de variables** (logaritmos, raíces cuadradas) puede reducir la correlación cuando la relación entre predictoras es no lineal. El **Análisis de Componentes Principales (PCA)** transforma las variables originales en un conjunto de componentes no correlacionados, eliminando la multicolinealidad por construcción, aunque a costa de la interpretabilidad directa en términos de las variables originales. Otra opción es **crear índices o variables suma** que combinen la información de variables correlacionadas en una sola (común en variables financieras). La **validación cruzada** permite evaluar si la multicolinealidad está afectando realmente el desempeño predictivo del modelo en datos no vistos. El análisis de **VIF** sirve tanto para diagnosticar como para guiar decisiones sobre qué variables intervenir. Finalmente, las técnicas de **regularización** — **Ridge** y **Lasso** — abordan el problema directamente en la estimación: ambas penalizan la magnitud de los coeficientes mediante un hiperparámetro $\lambda$, reduciendo la inestabilidad causada por la multicolinealidad. Ridge penaliza la suma de los coeficientes al cuadrado (reduce su magnitud sin llevarlos a cero), mientras que Lasso penaliza la suma de los valores absolutos, lo cual puede llevar algunos coeficientes exactamente a cero, logrando selección automática de variables y un modelo más simple.

## Modelamiento matemático

**Regresión Ridge (penalización L2):**

y = \beta_0 + \beta_1x_1 + \beta_2x_2 + \cdots + \beta_px_p + \lambda\sum_{i=1}^{p}\beta_i^2

**Regresión Lasso (penalización L1):**

y = \beta_0 + \beta_1x_1 + \beta_2x_2 + \cdots + \beta_px_p + \lambda\sum_{i=1}^{p}|\beta_i|

## Explicación del modelamiento

- En ambos casos, el término de penalización se suma a la función de costo que se minimiza (la suma de cuadrados del error), de modo que el algoritmo ya no solo busca minimizar el error de ajuste, sino también **mantener los coeficientes pequeños**, lo cual reduce directamente el efecto de la inflación de varianza causada por la multicolinealidad.
- El hiperparámetro $\lambda$ controla la **intensidad de la penalización**: con $\lambda=0$ ambos métodos se reducen a MCO ordinario; a medida que $\lambda$ aumenta, los coeficientes se "encogen" cada vez más hacia cero.
- La diferencia clave entre Ridge y Lasso está en la **forma geométrica de la penalización**: Ridge (penalización cuadrática) reduce los coeficientes de forma suave sin eliminarlos, útil cuando se cree que todas las variables aportan algo de información; Lasso (penalización de valor absoluto) puede llevar coeficientes exactamente a **cero**, realizando así una selección automática de variables — útil cuando se sospecha que solo un subconjunto de predictoras es realmente relevante.
- Estas técnicas de regularización son particularmente valiosas cuando la eliminación manual de variables no es deseable (por ejemplo, cuando todas las variables tienen justificación teórica), permitiendo mantenerlas en el modelo mientras se controla su inestabilidad.
- El PCA, a diferencia de la regularización, no penaliza los coeficientes sino que **transforma el espacio de predictoras** en componentes ortogonales (no correlacionados por construcción), eliminando estructuralmente la fuente del problema, aunque sacrificando la interpretación directa de cada coeficiente en términos de las variables originales.

## En cortas palabras

Este tema resume las **distintas estrategias disponibles para corregir o mitigar la multicolinealidad** una vez detectada: desde soluciones simples (eliminar o combinar variables) hasta técnicas más sofisticadas (PCA, Ridge, Lasso) que preservan más información pero requieren mayor sofisticación estadística e interpretativa.

## Casos de uso y aplicación

- **Modelos financieros:** crear índices compuestos a partir de múltiples indicadores de estados financieros altamente correlacionados.
- **Modelos con muchas predictoras (alta dimensionalidad):** usar PCA o Lasso cuando el número de variables es grande y varias están correlacionadas entre sí.
- **Modelos predictivos en producción (Machine Learning):** Ridge y Lasso son ampliamente usados como técnicas estándar de regularización para mejorar la generalización del modelo.
- **Investigación aplicada con variables teóricamente relevantes:** usar Ridge cuando se desea mantener todas las variables por justificación teórica, en lugar de eliminarlas.
- **Selección automática de variables:** usar Lasso como herramienta de selección cuando no hay claridad teórica previa sobre qué variables mantener.

## Ejemplo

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
