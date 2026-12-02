<%--
    Archivo: index.jsp
    Descripcion: Formulario de captura de hasta 4 valores numericos.
    El usuario puede ingresar los valores en cualquier orden.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Identificador de Figuras Geometricas</title>
    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>
    <div class="contenedor">
        <h1>Identificador de Figuras Geometricas</h1>

        <!-- Texto de ayuda para el usuario -->
        <p class="descripcion">
            Ingrese entre 1 y 4 valores numericos. El sistema identificara
            automaticamente la figura geomtrica y calculara sus propiedades.
        </p>

        <!-- Formulario que envia los datos a procesarFigura.jsp por metodo POST -->
        <form action="procesarFigura.jsp" method="post">
            <div class="grupo-campos">
                <label for="valor1">Valor 1:</label>
                <input type="number" step="any" min="0" id="valor1" name="valor1">

                <label for="valor2">Valor 2:</label>
                <input type="number" step="any" min="0" id="valor2" name="valor2">

                <label for="valor3">Valor 3:</label>
                <input type="number" step="any" min="0" id="valor3" name="valor3">

                <label for="valor4">Valor 4:</label>
                <input type="number" step="any" min="0" id="valor4" name="valor4">
            </div>

            <div class="acciones">
                <button type="submit">Analizar figura</button>
                <button type="reset">Limpiar</button>
            </div>
        </form>
    </div>
</body>
</html>