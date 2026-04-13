package com.mycompany.umataventaquemada.servlet;

import com.mycompany.umataventaquemada.dao.ProductorDAO;
import com.mycompany.umataventaquemada.modelo.Productor;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "ProductorServlet", urlPatterns = {"/ProductorServlet"})
public class ProductorServlet extends HttpServlet {

    private final ProductorDAO dao = new ProductorDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // Guardar rol
        String rolParam = request.getParameter("rol");
        if (rolParam != null) {
            request.getSession().setAttribute("rol", rolParam);
        }

        String accion = request.getParameter("accion");
        if (accion == null) {
            accion = "listar";
        }

        String rol = (String) request.getSession().getAttribute("rol");

        // Bloqueo para rol consulta
        if ("consulta".equals(rol)) {
            if ("nuevo".equals(accion) || "editar".equals(accion)
                    || "eliminar".equals(accion) || "confirmarEliminar".equals(accion)) {

                response.sendRedirect(request.getContextPath() + "/ProductorServlet?accion=listar");
                return;
            }
        }

        switch (accion) {

            case "listar":
                List<Productor> lista = dao.listarTodos();
                request.setAttribute("productores", lista);
                request.getRequestDispatcher("/WEB-INF/vistas/listado.jsp").forward(request, response);
                break;

            case "nuevo":
                request.setAttribute("productor", new Productor());
                request.setAttribute("modoEdicion", false);
                request.getRequestDispatcher("/WEB-INF/vistas/formulario.jsp").forward(request, response);
                break;

            case "editar":
                int idEditar = Integer.parseInt(request.getParameter("id"));

                Productor pEditar = null;
                for (Productor p : dao.listarTodos()) {
                    if (p.getId() == idEditar) {
                        pEditar = p;
                        break;
                    }
                }

                request.setAttribute("productor", pEditar);
                request.setAttribute("modoEdicion", true);
                request.getRequestDispatcher("/WEB-INF/vistas/formulario.jsp")
                        .forward(request, response);
                break;

            case "confirmarEliminar":
                int idConfirmar = Integer.parseInt(request.getParameter("id"));

                Productor pConfirmar = null;
                for (Productor p : dao.listarTodos()) {
                    if (p.getId() == idConfirmar) {
                        pConfirmar = p;
                        break;
                    }
                }

                request.setAttribute("productor", pConfirmar);
                request.getRequestDispatcher("/WEB-INF/vistas/confirmacion.jsp")
                        .forward(request, response);
                break;

            case "eliminar":
                int idEliminar = Integer.parseInt(request.getParameter("id"));
                dao.eliminar(idEliminar);

                response.sendRedirect(request.getContextPath()
                        + "/ProductorServlet?accion=listar");
                break;
            case "buscar":
                String termino = request.getParameter("termino");
                String tipoBusq = request.getParameter("tipoBusqueda");

                List<Productor> resultados;

                if ("cedula".equals(tipoBusq)) {
                    Productor encontrado = dao.buscarPorCedula(termino);
                    resultados = new java.util.ArrayList<>();
                    if (encontrado != null) {
                        resultados.add(encontrado);
                    }
                } else {
                    resultados = dao.buscarPorNombre(termino);
                }

                request.setAttribute("productores", resultados);
                request.setAttribute("termino", termino);
                request.getRequestDispatcher("/WEB-INF/vistas/listado.jsp").forward(request, response);
                break;

            default:
                response.sendRedirect(request.getContextPath() + "/ProductorServlet?accion=listar");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String accion = request.getParameter("accion");
        if (accion == null) {
            accion = "";
        }

        String rol = (String) request.getSession().getAttribute("rol");

        if ("consulta".equals(rol)) {
            response.sendRedirect(request.getContextPath() + "/ProductorServlet?accion=listar");
            return;
        }

        switch (accion) {

            case "insertar":
                Productor nuevo = construirProductor(request);
                dao.insertar(nuevo);
                break;

            case "actualizar":
                Productor actualizado = construirProductor(request);
                actualizado.setId(Integer.parseInt(request.getParameter("id")));
                dao.actualizar(actualizado);
                break;
        }

        response.sendRedirect(request.getContextPath() + "/ProductorServlet?accion=listar");
    }

    private Productor construirProductor(HttpServletRequest request) {
        Productor p = new Productor();

        p.setNombres(request.getParameter("nombres"));
        p.setApellidos(request.getParameter("apellidos"));
        p.setCedula(request.getParameter("cedula"));
        p.setVereda(request.getParameter("vereda"));
        p.setTelefono(request.getParameter("telefono"));
        p.setCorreo(request.getParameter("correo"));
        p.setProductoPrincipal(request.getParameter("productoPrincipal"));

        String ha = request.getParameter("hectareas");
        p.setHectareas((ha != null && !ha.isEmpty()) ? Double.parseDouble(ha) : 0.0);

        p.setTieneRiego(request.getParameter("tieneRiego") != null);

        p.setObservaciones(request.getParameter("observaciones"));

        return p;
    }
}
