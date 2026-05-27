package com.mycompany.artesaniasweb;

import com.mycompany.artesaniasweb.dao.ProductoDAO;
import com.mycompany.artesaniasweb.model.Producto;
import java.sql.SQLException;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class ProductoServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            out.println("<html><body>");
            out.println("<h2>Este Servlet está preparado para recibir datos vía POST</h2>");
            out.println("<p>Por favor use el formulario JSP para registrar productos.</p>");
            out.println("</body></html>");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String nombre = request.getParameter("nombre");
        String precioStr = request.getParameter("precio");

        double precio = Double.parseDouble(precioStr);

        // Crear objeto Producto
        Producto producto = new Producto();
        producto.setNombre(nombre);
        producto.setPrecio(precio);

        // Usar DAO para insertar
        ProductoDAO dao = new ProductoDAO();
        try {
            dao.insertarProducto(producto);

            response.setContentType("text/html;charset=UTF-8");
            try (PrintWriter out = response.getWriter()) {
                out.println("<html><body>");
                out.println("<h1>Producto guardado correctamente</h1>");
                out.println("<p>Nombre: " + nombre + "</p>");
                out.println("<p>Precio: " + precio + "</p>");
                out.println("</body></html>");
            }
        } catch (SQLException e) {
            throw new ServletException("Error al insertar producto", e);
        }
    }
}
