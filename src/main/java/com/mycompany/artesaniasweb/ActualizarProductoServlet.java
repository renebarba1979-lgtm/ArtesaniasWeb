package com.mycompany.artesaniasweb;

import com.mycompany.artesaniasweb.dao.ProductoDAO;
import com.mycompany.artesaniasweb.model.Producto;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/ActualizarProductoServlet")
public class ActualizarProductoServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String nombre = request.getParameter("nombre");
        double precio = Double.parseDouble(request.getParameter("precio"));

        Producto producto = new Producto();
        producto.setId(id);
        producto.setNombre(nombre);
        producto.setPrecio(precio);

        ProductoDAO dao = new ProductoDAO();
        try {
            dao.actualizarProducto(producto);
            response.sendRedirect("editarProductos.jsp");
        } catch (SQLException e) {
            throw new ServletException("Error al actualizar producto", e);
        }
    }
}
