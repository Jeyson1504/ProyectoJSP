# ProyectoSP — Identificación y Cálculo de Figuras Geométricas

Aplicación web desarrollada en **JSP** que identifica automáticamente una
figura geométrica a partir de los valores ingresados por el usuario y
calcula sus propiedades (área, perímetro, etc.).

## Figuras soportadas

| Valores ingresados | Figura identificada      | Cálculos                          |
|--------------------|--------------------------|-----------------------------------|
| 1                  | Círculo                  | Radio, diámetro, circunferencia, área |
| 3                  | Triángulo (equilátero, isósceles o escaleno) | Tipo y área (Herón) |
| 4 iguales          | Cuadrado                 | Perímetro y área                  |
| 4 con 2 pares iguales | Rectángulo            | Perímetro y área                  |

## Estructura del proyecto

## Cómo ejecutarlo

1. Tener instalado **Apache Tomcat 9+** y **JDK 8+**.
2. Copiar la carpeta del proyecto en `tomcat/webapps/`.
3. Iniciar Tomcat y abrir: `http://localhost:8080/ProyectoJSP/`

~Jeyson
