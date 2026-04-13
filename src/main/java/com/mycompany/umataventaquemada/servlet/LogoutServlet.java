package com.mycompany.umataventaquemada.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 🔥 destruir sesión
        request.getSession().invalidate();

        // 🔥 redirigir al login
        response.sendRedirect("index.jsp");
    }
}