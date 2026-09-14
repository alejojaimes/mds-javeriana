# 16 · M3. Diagnóstico

**Curso:** Modelos Estadísticos para la toma de decisiones
**Unidad:** 2 — Modelo de Regresión Lineal Múltiple
**Fuente original:** sección `M3` de `full_context.md`

---

## Descripción corta

Existen varios diagnósticos formales para detectar multicolinealidad en un modelo de regresión. El primero es examinar la **matriz de correlaciones** entre predictoras ($COR(X_j,X_k)$), útil cuando la dependencia casi lineal involucra solo dos variables, aunque correlaciones bivariadas bajas no descartan multicolinealidad si la dependencia involucra tres o más variables simultáneamente. El diagnóstico más utilizado en la práctica es el **Factor de Inflación de Varianza** ($VIF_j$), calculado como $1/(1-R_j^2)$, donde $R_j^2$ proviene de regresar $X_j$ sobre las demás predictoras; se considera que no hay problema si $VIF_j\leq5$, moderado si está entre 5 y 10, y grave si supera 10. Un enfoque más profundo es el **análisis de valores propios** de $X'X$, que evalúa si existen valores propios cercanos a cero (indicando casi-singularidad). De ahí se derivan el **número de condición** $\kappa=\lambda_{max}/\lambda_{min}$ (evaluado en R como $\sqrt\kappa$, con umbrales 10 y 31.62 para clasificar el problema como inexistente, moderado o grave) y el **índice de condición** $\kappa_j=\lambda_{max}/\lambda_j$ para cada valor propio individual, que identifica cuántas dependencias casi lineales distintas existen entre las predictoras. Finalmente, las **proporciones de descomposición de varianza** ($\pi_{ij}$) indican qué proporción de la varianza de cada $\hat\beta_j$ se debe a cada valor propio; cuando dos o más coeficientes tienen proporciones altas ($\pi_{ij}>0.5$) asociadas al mismo valor propio pequeño, esto identifica específicamente **cuáles** variables están involucradas en la relación casi lineal, complementando lo que el índice de condición solo detecta de forma global.

## Modelamiento matemático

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

## Explicación del modelamiento

- La **matriz de correlaciones** es el diagnóstico más simple e intuitivo, pero **insuficiente**: solo detecta relaciones lineales entre pares de variables, y no capta dependencias más complejas que involucren tres o más predictoras simultáneamente (multicolinealidad "oculta").
- El **VIF** es la traducción directa del término $c_{jj}^*$ visto en la sección de causas/efectos: cuantifica cuánto se infla la varianza de $\hat\beta_j$ específicamente por la correlación de $X_j$ con las demás predictoras, siendo el diagnóstico más usado por su interpretación directa variable por variable.
- El **número de condición** y el **índice de condición** están basados en los **valores propios (eigenvalores)** de $X'X$: cuando hay multicolinealidad, algunos valores propios se acercan a cero, haciendo que la razón $\lambda_{max}/\lambda_j$ se dispare. El número de condición usa solo el valor propio más pequeño (visión global), mientras que el índice de condición evalúa **cada valor propio por separado**, permitiendo detectar si existe **más de una** relación casi lineal simultánea entre las predictoras (cada valor propio pequeño señala una dependencia distinta).
- Las **proporciones de descomposición de varianza** son el complemento necesario al índice de condición: mientras este último dice "existe un problema asociado a este valor propio", las proporciones $\pi_{ij}$ dicen **cuáles coeficientes específicos** están siendo afectados por ese valor propio pequeño, permitiendo identificar exactamente qué variables están involucradas en la relación de dependencia.
- En conjunto, estos diagnósticos forman una **secuencia de profundidad creciente**: la matriz de correlaciones da una primera alerta simple, el VIF cuantifica el efecto por variable, y el análisis de valores propios (número/índice de condición + proporciones de varianza) ofrece el diagnóstico más completo, capaz de detectar relaciones complejas entre múltiples variables y señalar específicamente cuáles están involucradas.

## En cortas palabras

Este tema enseña **las distintas herramientas formales para detectar, cuantificar e identificar** qué variables predictoras están generando multicolinealidad en un modelo, desde el diagnóstico más simple (correlaciones) hasta el más completo (descomposición de valores propios), permitiendo decidir con evidencia si es necesario corregir el modelo.

## Casos de uso y aplicación

- **Validación previa a la interpretación de un modelo:** calcular VIF de forma rutinaria antes de interpretar coeficientes individuales.
- **Selección de variables:** usar el VIF o el índice de condición para decidir qué variable eliminar cuando dos o más están altamente correlacionadas.
- **Modelos con muchas predictoras (alta dimensionalidad):** el análisis de valores propios es especialmente útil para detectar dependencias complejas entre múltiples variables simultáneamente, no visibles en la matriz de correlaciones simple.
- **Auditoría técnica de modelos econométricos:** reportar VIF e índices de condición como parte del control de calidad de un modelo antes de publicarlo o usarlo en decisiones.
- **Ciencia de datos aplicada:** como paso estándar de preprocesamiento antes de ajustar modelos de regresión lineal con muchas variables (ej. modelos de precios, scoring crediticio).

## Ejemplo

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
