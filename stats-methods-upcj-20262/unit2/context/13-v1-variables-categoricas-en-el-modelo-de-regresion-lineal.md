# 13 · V1. Variables Categóricas en el modelo de Regresión Lineal

**Curso:** Modelos Estadísticos para la toma de decisiones
**Unidad:** 2 — Modelo de Regresión Lineal Múltiple
**Fuente original:** sección `V1` de `full_context.md`

---

## Descripción corta

Cuando se desea incluir variables categóricas (cualitativas) en un modelo de regresión lineal múltiple, es necesario transformarlas en **variables ficticias** (también llamadas binarias, dicotómicas o *dummy*), las cuales solo pueden tomar los valores 0 ó 1. Para una variable categórica con $k$ categorías, se requieren $(k-1)$ variables binarias, dejando siempre una categoría como **referencia o base** (aquella codificada implícitamente con ceros en todas las variables binarias). En el caso de una variable con dos categorías (ej. genotipo), se crea una única variable $D_1$ que distingue entre la categoría de referencia (valor 0) y la otra categoría (valor 1); el coeficiente $\hat\beta_1$ asociado representa el cambio promedio en la respuesta atribuible a pertenecer a la categoría codificada como 1, respecto a la de referencia. Para variables con tres o más categorías (ej. finca, con tres niveles), se requieren dos o más variables binarias simultáneamente, y R genera automáticamente estas variables dejando la primera categoría como base. Cada coeficiente asociado a una variable binaria se interpreta como el **valor promedio adicional** (positivo o negativo, según el signo) de la respuesta para esa categoría, en comparación con la categoría de referencia, manteniendo las demás condiciones constantes.

## Modelamiento matemático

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

## Explicación del modelamiento

- La **categoría de referencia** (codificada como (0,0,…,0) en todas las variables binarias) queda "absorbida" en el intercepto $\beta_0$, que representa el valor promedio de la respuesta para esa categoría base.
- Cada coeficiente $\beta_j$ asociado a una variable binaria mide el **efecto diferencial** de pertenecer a esa categoría específica, respecto a la categoría de referencia, manteniendo todo lo demás constante — es una interpretación de "diferencia de medias" incorporada dentro del marco de regresión.
- Se usan $(k-1)$ variables binarias (nunca $k$) porque incluir una variable por cada categoría generaría **multicolinealidad perfecta** (la suma de todas las variables binarias sería siempre igual a 1, equivalente al intercepto), haciendo que $X'X$ sea singular y no invertible.
- La elección de la **categoría de referencia** es arbitraria mas no irrelevante para la interpretación: cambia el significado de cada coeficiente (siempre relativo a la base elegida), aunque no cambia las predicciones del modelo ni su ajuste global.
- En el ejemplo de `finca`, los coeficientes $D_2=9.936$ y $D_3=7.104$ (ambos significativos, $p<0.001$) indican que los árboles de FINCA2 y FINCA3 pesan en promedio más que los de FINCA1 (la base), siendo el efecto de FINCA2 el mayor de los dos.

## En cortas palabras

Este tema enseña **cómo incorporar variables cualitativas (como categorías, grupos o tipos) dentro de un modelo de regresión lineal**, convirtiéndolas en variables binarias 0/1, de forma que cada coeficiente estimado se interprete como la diferencia promedio de la respuesta entre esa categoría y una categoría base de referencia.

## Casos de uso y aplicación

- **Estudios agrícolas y biológicos:** comparar rendimiento, peso o crecimiento entre distintas variedades, genotipos o ubicaciones (fincas, parcelas).
- **Estudios de mercado:** incluir región, canal de venta o segmento de cliente como predictoras categóricas del gasto o las ventas.
- **Recursos humanos:** modelar el salario en función de nivel educativo, departamento o tipo de contrato.
- **Salud pública:** incluir grupo de tratamiento, sexo o región geográfica como predictoras categóricas de un desenlace clínico.
- **Cualquier modelo con factores de agrupación:** siempre que se desee comparar el efecto promedio entre grupos dentro de un modelo de regresión múltiple.

## Ejemplo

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
