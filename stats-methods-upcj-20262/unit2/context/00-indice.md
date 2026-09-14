# Índice — Unidad 2: Modelo de Regresión Lineal Múltiple

Curso: **Modelos Estadísticos para la toma de decisiones**
Unidad 2: Modelo de Regresión Lineal Múltiple (RLM) — estructura matricial, estimación por Mínimos Cuadrados Ordinarios (MCO), propiedades de los estimadores, supuestos y su validación, inferencia sobre parámetros y pronósticos, indicadores de ajuste, variables categóricas y multicolinealidad.

Este material fue dividido en un archivo por tema, a partir del documento original `full_context.md`, para conservar el 100% del contenido (texto, fórmulas, código en R e interpretaciones) con mejor contexto por separado.

## Archivos de la Unidad 2

**Conceptos**

1. **[01-c1-modelo-de-regresion-lineal-multiple.md](./01-c1-modelo-de-regresion-lineal-multiple.md)** — Definición del MRLM, ecuación del modelo, supuestos, interpretación de β₀ y βⱼ, casos de uso y ejemplo en R (precio de vivienda).
2. **[02-c2-correlacion-y-analisis-de-asociaciones.md](./02-c2-correlacion-y-analisis-de-asociaciones.md)** — Correlación y análisis de asociaciones entre predictoras, matriz de dispersión (`pairs`, `ggpairs`), multicolinealidad exploratoria.
3. **[03-c3-algebra-lineal-para-mco-vectores-matrices-y-formas-cuadraticas.md](./03-c3-algebra-lineal-para-mco-vectores-matrices-y-formas-cuadraticas.md)** — Vectores, matrices, formas cuadráticas, matriz sombrero (hat matrix), aplicadas a la estimación por MCO.
4. **[04-c4-notacion-matricial-del-mrlm.md](./04-c4-notacion-matricial-del-mrlm.md)** — Notación matricial $Y = X\beta + \varepsilon$, matriz de varianzas-covarianzas, propiedad $V[Ay] = A\Sigma_y A'$.

**Estimación**

5. **[05-e1-estimacion-cuadrados-ordinarios.md](./05-e1-estimacion-cuadrados-ordinarios.md)** — Estimación por MCO paso a paso: ecuaciones normales, $\hat\beta = (X'X)^{-1}X'y$, comparación manual vs. `lm()`.
6. **[06-e2-propiedades-de-los-estimadores-mco.md](./06-e2-propiedades-de-los-estimadores-mco.md)** — Propiedades de los estimadores MCO (insesgadez, varianza), verificación empírica por simulación Monte Carlo.
7. **[07-e3-validacion-de-los-supuestos-del-modelo.md](./07-e3-validacion-de-los-supuestos-del-modelo.md)** — Validación de supuestos: residuales estandarizados/estudentizados, normalidad (Shapiro-Wilk), homocedasticidad (Goldfeld-Quandt), independencia (Durbin-Watson).

**Inferencia**

8. **[08-i1-inferencia-sobre-los-parametros.md](./08-i1-inferencia-sobre-los-parametros.md)** — Pruebas de hipótesis e intervalos de confianza sobre los parámetros; interpretaciones lin-lin, log-lin, lin-log, log-log.
9. **[09-i2-inferencia-sobre-un-subconjunto-de-parametros.md](./09-i2-inferencia-sobre-un-subconjunto-de-parametros.md)** — Prueba de un subconjunto de coeficientes vía SSextra, prueba F (`anova()`) e hipótesis lineal general (`car::linearHypothesis()`).
10. **[10-i3-inferencia-sobre-media-y-pronosticos.md](./10-i3-inferencia-sobre-media-y-pronosticos.md)** — Intervalo de confianza para la respuesta media E[Y|x₀] vs. intervalo de predicción para un valor futuro; riesgo de extrapolación.

**Ajustes del modelo**

11. **[11-a1-indicadores-de-ajuste.md](./11-a1-indicadores-de-ajuste.md)** — Observaciones influenciales: Distancia de Cook, DFFITS, DFBETAS, `influence.measures()`.
12. **[12-a2-validacion-cruzada.md](./12-a2-validacion-cruzada.md)** — Validación cruzada simple y doble (partición estimación/validación, correlación observado vs. ajustado).

**Variables categóricas**

13. **[13-v1-variables-categoricas-en-el-modelo-de-regresion-lineal.md](./13-v1-variables-categoricas-en-el-modelo-de-regresion-lineal.md)** — Inclusión de variables categóricas (dummy) en el MRLM, codificación automática vs. manual, cambio de categoría de referencia.

**Multicolinealidad**

14. **[14-m1-multicolinealidad-definicion-causas-y-efectos.md](./14-m1-multicolinealidad-definicion-causas-y-efectos.md)** — Definición, multicolinealidad exacta vs. aproximada, efecto sobre significancia individual vs. prueba F conjunta.
15. **[15-m2-causas-y-efectos.md](./15-m2-causas-y-efectos.md)** — Causas y efectos: inflación de varianza ($c_{jj}^*$), patrón "F significativa, ningún t individual".
16. **[16-m3-diagnostico.md](./16-m3-diagnostico.md)** — Diagnóstico: VIF, número e índice de condición, proporciones de descomposición de varianza (paquete `mctest`).
17. **[17-m4-alternativas-para-la-multicolinealidad.md](./17-m4-alternativas-para-la-multicolinealidad.md)** — Alternativas: comparación de MCO, Ridge y Lasso (`glmnet`) ante multicolinealidad.

## Documento fuente

El archivo original **[full_context.md](./full_context.md)** se conserva íntegro en esta misma carpeta como respaldo; los 17 archivos anteriores son una partición exacta de su contenido (cada uno corresponde a una sección `## Cx/Ex/Ix/Ax/Vx/Mx.` del original), sin resumir ni omitir texto, fórmulas o código.
