package com.mycompany.umataventaquemada.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    // 🔥 ÚNICA CÉDULA ADMIN
    private static final String CEDULA_ADMIN = "1021675982"; // <-- cámbiala

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String rol = request.getParameter("rol");
        String cedula = request.getParameter("cedula");

        HttpSession session = request.getSession();

        // 👉 SI ES ADMIN
        if ("admin".equals(rol)) {

            // 🔐 VALIDACIÓN
            if (cedula != null && cedula.equals(CEDULA_ADMIN)) {

                session.setAttribute("rol", "admin");
                session.setAttribute("cedula", cedula);

                response.sendRedirect("ProductorServlet?accion=listar");

            } else {
                // ❌ ERROR
                request.setAttribute("error", "No es un administrador");
                request.getRequestDispatcher("index.jsp").forward(request, response);
            }

        } else {
            // 👨‍🌾 PRODUCTOR
            session.setAttribute("rol", "consulta");
            session.setAttribute("cedula", cedula);

            response.sendRedirect("ProductorServlet?accion=listar");
        }
    }
}