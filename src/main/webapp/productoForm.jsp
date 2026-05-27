<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Formulario Producto</title>
</head>
<body>
    <h1>Registro de Producto</h1>
    <form action="producto" method="post">
        <label for="nombre">Nombre:</label>
        <input type="text" id="nombre" name="nombre"><br><br>

        <label for="precio">Precio:</label>
        <input type="text" id="precio" name="precio"><br><br>

        <input type="submit" value="Guardar">
    </form>
</body>
</html>
