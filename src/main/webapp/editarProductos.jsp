<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.mycompany.artesaniasweb.model.Producto" %>
<%@ page import="com.mycompany.artesaniasweb.dao.ProductoDAO" %>

<html>
<head>
    <title>Editar Productos</title>
</head>
<body>
    <h2>Editar Productos</h2>

    <!-- ✅ Mostrar mensaje de confirmación si existe -->
    <%
        String mensaje = request.getParameter("mensaje");
        if (mensaje != null) {
    %>
        <p style="color:green; font-weight:bold;"><%= mensaje %></p>
    <%
        }
    %>

    <table border="1" cellpadding="5">
        <tr>
            <th>ID</th>
            <th>Nombre</th>
            <th>Precio</th>
            <th>Acciones</th>
        </tr>
        <%
            ProductoDAO dao = new ProductoDAO();
            List<Producto> lista = dao.listarProductos();
            for (Producto p : lista) {
        %>
        <tr>
            <td><%= p.getId() %></td>
            <td>
                <!-- Formulario de actualización -->
                <form action="${pageContext.request.contextPath}/ActualizarProductoServlet" method="post">
                    <input type="hidden" name="id" value="<%= p.getId() %>"/>
                    <input type="text" name="nombre" value="<%= p.getNombre() %>" required minlength="3"/>
                    <input type="number" name="precio" value="<%= p.getPrecio() %>" required min="1" step="0.01"/>
                    <input type="submit" value="Actualizar"/>
                </form>
            </td>
            <td><%= p.getPrecio() %></td>
            <td>
                <!-- Enlace de eliminación -->
                <a href="${pageContext.request.contextPath}/EliminarProductoServlet?id=<%= p.getId() %>">Borrar</a>
            </td>
        </tr>
        <% } %>
    </table>
</body>
</html>
