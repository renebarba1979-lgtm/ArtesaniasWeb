<%@ page import="java.util.List" %>
<%@ page import="com.mycompany.artesaniasweb.model.Producto" %>
<%@ page import="com.mycompany.artesaniasweb.dao.ProductoDAO" %>

<html>
<head>
    <title>Lista de Productos</title>
</head>
<body>
    <h2>Productos registrados</h2>
    <table border="1" cellpadding="5">
        <tr>
            <th>ID</th>
            <th>Nombre</th>
            <th>Precio</th>
        </tr>
        <%
            ProductoDAO dao = new ProductoDAO();
            List<Producto> lista = dao.listarProductos();
            for (Producto p : lista) {
        %>
        <tr>
            <td><%= p.getId() %></td>
            <td><%= p.getNombre() %></td>
            <td><%= p.getPrecio() %></td>
        </tr>
        <% } %>
    </table>
</body>
</html>
