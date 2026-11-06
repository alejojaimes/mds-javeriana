# Unidad 3: Modelos lineales generalizados

## Introducción

En esta unidad trabajaremos las siguientes temáticas:

* Conceptos básicos del Modelos Generalizados.
* Modelo de regresión logit binomial.

Para lograr la comprensión de cada uno de estos temas, tendrás la opción de realizar lecturas, ver videos y desarrollar ejercicios que te permitan evidenciar lo aprendido.

## Objetivo

Reconocer los conceptos de modelos de regresión generalizados a través de la revisión de la teoría y apoyados en la simulación de escenarios para identificar las fortalezas de estos modelos.

## Fecha de inicio

8 de septiem... *(el texto original llegó truncado: "8 de septiem")*

---

## Introducción al modelo logit

El modelo logit es una poderosa herramienta de clasificación que desempeña un papel central en la ciencia de datos y permite tomar decisiones informadas y precisas en una variedad de dominios.

En esta unidad se presenta el Modelo de Regresión Logística binomial:

* Principales conceptos
* El modelo
* Estimación
* Evaluación del modelo

![Curva logística: respuesta binaria (y = 0 ó 1) en función de x, con la curva sigmoide ajustada en naranja](./img/curva-logistica.png)

*Figura 1. Datos con respuesta binaria (puntos sobre y = 0 e y = 1) y curva logística ajustada (naranja); la línea vertical marca x = 0, donde la probabilidad estimada es 0.5.*

![Proceso de modelado: definición de objetivos, recolección de los datos, exploración y limpieza de datos, división de los datos train/test, estimación del modelo, evaluación del modelo, ajuste del modelo, validación cruzada, interpretación de los resultados y despliegue del modelo](./img/proceso-modelado.png)

*Figura 2. Proceso de modelado (en orden):*

1. Definición de objetivos
2. Recolección de los datos
3. Exploración y limpieza de datos
4. División de los datos: train / test
5. Estimación del modelo
6. Evaluación del modelo
7. Ajuste del modelo
8. Validación cruzada
9. Interpretación de los resultados
10. Despliegue del modelo

## Tutorial interactivo

El siguiente código en R te permitirá acceder a un tutorial para revisar lo aprendido:

```r
install.packages("learnr")          # solo una vez
install.packages("devtools")        # solo una vez
devtools::install_github("centro-magis/paqueteMODELOS")  # descarga paquete
learnr::run_tutorial("tutorial301", "paqueteMODELOS")    # carga tutorial
```
