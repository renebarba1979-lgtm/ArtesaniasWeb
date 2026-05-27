<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>ArtesaniasWeb</title>
</head>
<body>
    <!-- Saludo de bienvenida -->
    <h1>Bienvenido a ArtesaniasWeb</h1>
    <p>Página Principal.</p>

    <!-- Menú principal -->
    <h2>Opciones</h2>
    <ul>
        <li><a href="listaProductos.jsp">Listar productos</a></li>
        <li><a href="editarProductos.jsp">Editar productos</a></li>
    </ul>

    <!-- Formulario de producto -->
    <h2>Registrar producto</h2>
    <form action="${pageContext.request.contextPath}/producto" method="post" onsubmit="return validarFormulario()">
        <label for="nombre">Nombre:</label>
        <input type="text" id="nombre" name="nombre" required minlength="3"><br><br>

        <label for="precio">Precio:</label>
        <input type="number" id="precio" name="precio" required min="1" step="0.01"><br><br>

        <input type="submit" value="Guardar">
    </form>

    <script>
    function validarFormulario() {
        const nombre = document.getElementById("nombre").value.trim();
        const precio = document.getElementById("precio").value;

        if (nombre.length < 3) {
            alert("El nombre debe tener al menos 3 caracteres.");
            return false;
        }
        if (isNaN(precio) || precio <= 0) {
            alert("El precio debe ser un número mayor que 0.");
            return false;
        }
        return true;
    }
    </script>
</body>
</html>
