<%--
    Archivo: procesarFigura.jsp
    Descripcion: Recibe los valores del formulario, los valida, identifica
                 la figura geometrica y muestra los calculos correspondientes.
    Figuras soportadas: Circulo, Cuadrado, Rectangulo y Triangulo.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.Arrays" %>
<%@ page import="java.util.List" %>
<%
    // ============================================================
    // 1. RECEPCION Y VALIDACION DE DATOS
    // ============================================================
    int CantidadMaxima = 4; //es el numero maximo de valores que se pueden ingresar
    double[] arregloValores = new double[CantidadMaxima]; //aqui se guardan los valores validos
    int totalValores = 0; //valores registrados hasta el momento
    String mensajeError = null;

    try {
        // Recorremos los 4 posibles campos del formulario
        for (int i = 1; i <= CantidadMaxima; i++) {
            String texto = request.getParameter("valor" + i);

            // Si el campo esta vacio o es nulo, lo ignoramos
            if (texto != null && !texto.trim().isEmpty()) {
                double numero = Double.parseDouble(texto.trim());

                // Validacion: no se aceptan valores negativos ni cero
                if (numero <= 0) {
                    mensajeError = "Todos los valores deben ser mayores que cero.";
                    break;
                }

                arregloValores[totalValores] = numero;
                totalValores++;
            }
        }

        // Validacion: se requiere al menos un valor
        if (mensajeError == null && totalValores == 0) {
            mensajeError = "Debe ingresar al menos un valor numerico.";
        }

    } catch (NumberFormatException ex) {
        mensajeError = "Uno de los valores ingresados no es un numero valido.";
    }

    // ============================================================
    // 2. VARIABLES DE RESULTADO
    // ============================================================
    String nombreFigura = "";
    List<String> filasResultado = new ArrayList<String>(); //cada linea es "Propiedad:Valor"
    String detalleAdicional = "";

    // Solo se procesa si no hubo errores de validacion
    if (mensajeError == null) {

        // --------------------------------------------------------
        // CASO 1: CIRCULO (exactamente 1 valor = radio)
        // --------------------------------------------------------
        if (totalValores == 1) {
            nombreFigura = "Circulo";
            double radio = arregloValores[0];
            double diametro = 2 * radio;
            double circunferencia = 2 * Math.PI * radio;
            double area = Math.PI * Math.pow(radio, 2);

            filasResultado.add("Radio:" + String.format("%.2f", radio));
            filasResultado.add("Diametro:" + String.format("%.2f", diametro));
            filasResultado.add("Circunferencia:" + String.format("%.2f", circunferencia));
            filasResultado.add("Area:" + String.format("%.2f", area));

        // --------------------------------------------------------
        // CASO 2: CUADRADO Y RECTANGULO (exactamente 4 valores)
        // --------------------------------------------------------
        } else if (totalValores == 4) {
            Arrays.sort(arregloValores); //orden ascendente para comparar
            double a = arregloValores[0];
            double b = arregloValores[1];
            double c = arregloValores[2];
            double d = arregloValores[3];

            if (a == b && b == c && c == d) {
                // Todos iguales -> Cuadrado
                nombreFigura = "Cuadrado";
                double lado = a;
                double perimetro = lado * 4;
                double area = Math.pow(lado, 2);

                filasResultado.add("Lado:" + String.format("%.2f", lado));
                filasResultado.add("Perimetro:" + String.format("%.2f", perimetro));
                filasResultado.add("Area:" + String.format("%.2f", area));

            } else if (a == b && c == d) {
                // Dos pares iguales -> Rectangulo
                nombreFigura = "Rectangulo";
                double base = c;   //par mayor
                double altura = a; //par menor
                double perimetro = 2 * (base + altura);
                double area = base * altura;

                filasResultado.add("Base:" + String.format("%.2f", base));
                filasResultado.add("Altura:" + String.format("%.2f", altura));
                filasResultado.add("Perimetro:" + String.format("%.2f", perimetro));
                filasResultado.add("Area:" + String.format("%.2f", area));

            } else {
                mensajeError = "Con 4 valores solo se reconoce un Cuadrado "
                        + "(4 lados iguales) o un Rectangulo (2 pares de lados iguales).";
            }

        // --------------------------------------------------------
        // CASO 3: TRIANGULO (exactamente 3 valores)
        // --------------------------------------------------------
        } else if (totalValores == 3) {
            double a = arregloValores[0];
            double b = arregloValores[1];
            double c = arregloValores[2];

            // Desigualdad triangular: la suma de dos lados debe ser mayor que el tercero
            if ((a + b > c) && (a + c > b) && (b + c > a)) {
                nombreFigura = "Triangulo";

                // Clasificacion segun sus lados
                String tipo;
                if (a == b && b == c) {
                    tipo = "Equilatero";
                } else if (a == b || a == c || b == c) {
                    tipo = "Isosceles";
                } else {
                    tipo = "Escaleno";
                }

                // Formula de Heron
                double semiperimetro = (a + b + c) / 2.0;
                double area = Math.sqrt(
                        semiperimetro * (semiperimetro - a)
                        * (semiperimetro - b) * (semiperimetro - c));

                detalleAdicional = "Tipo de triangulo: " + tipo;
                filasResultado.add("Lado a:" + String.format("%.2f", a));
                filasResultado.add("Lado b:" + String.format("%.2f", b));
                filasResultado.add("Lado c:" + String.format("%.2f", c));
                filasResultado.add("Semiperimetro:" + String.format("%.2f", semiperimetro));
                filasResultado.add("Area:" + String.format("%.2f", area));

            } else {
                mensajeError = "Los 3 valores no forman un triangulo valido "
                        + "(no cumplen la desigualdad triangular).";
            }

        // --------------------------------------------------------
        // CASO 4: 2 valores -> no corresponde a ninguna figura pedida
        // --------------------------------------------------------
        } else {
            mensajeError = "No se reconoce una figura con " + totalValores
                    + " valores. Ingrese 1 (circulo), 3 (triangulo) o 4 (cuadrado/rectangulo).";
        }
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Resultado del analisis</title>
    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>
    <div class="contenedor">
        <h1>Resultado del analisis</h1>

        <% if (mensajeError != null) { %>
            <!-- Mostrar error si hubo problemas de validacion o identificacion -->
            <div class="mensaje error">
                <strong>Error:</strong> <%= mensajeError %>
            </div>
        <% } else { %>
            <div class="mensaje exito">
                <strong>Figura identificada:</strong> <%= nombreFigura %>
            </div>

            <% if (!detalleAdicional.isEmpty()) { %>
                <p class="detalle"><%= detalleAdicional %></p>
            <% } %>

            <!-- Tabla con los calculos realizados -->
            <table class="resultados">
                <thead>
                    <tr>
                        <th>Propiedad</th>
                        <th>Valor</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (String linea : filasResultado) {
                           int pos = linea.indexOf(':');
                           String propiedad = linea.substring(0, pos);
                           String valor = linea.substring(pos + 1).trim();
                    %>
                        <tr>
                            <td><%= propiedad %></td>
                            <td><%= valor %></td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        <% } %>

        <div class="acciones">
            <a href="index.jsp" class="boton">Volver al formulario</a>
        </div>
    </div>
</body>
</html>