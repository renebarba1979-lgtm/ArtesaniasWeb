package com.mycompany.artesaniasweb;

import com.mycompany.artesaniasweb.dao.ProductoDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/EliminarProductoServlet")
public class EliminarProductoServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        ProductoDAO dao = new ProductoDAO();
        try {
            dao.eliminarProducto(id); // elimina el producto
            // ✅ redirigir con mensaje de confirmación
            response.sendRedirect("editarProductos.jsp?mensaje=Producto+eliminado+satisfactoriamente");
        } catch (SQLException e) {
            throw new ServletException("Error al eliminar producto", e);
        }
    }
}