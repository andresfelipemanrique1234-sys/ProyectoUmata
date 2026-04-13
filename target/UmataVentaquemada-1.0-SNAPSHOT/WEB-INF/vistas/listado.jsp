<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.umataventaquemada.modelo.Productor"%>
<%@page import="java.util.List"%>

<%
    String rol = (String) session.getAttribute("rol");
    if (rol == null)
        rol = "consulta";
%>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>UMATA Ventaquemada — Productores</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

        <style>
            body {
                background: linear-gradient(135deg, #000000, #0f2f1f);
                font-family: "Segoe UI", sans-serif;
                color: #eaffea;
            }

            h2 {
                text-align: center;
                margin-bottom: 25px;
                font-weight: bold;
                letter-spacing: 1px;
            }

            .card {
                background: rgba(0, 255, 100, 0.05);
                border-radius: 25px;
                backdrop-filter: blur(20px);
                border: 1px solid rgba(0,255,100,0.2);
            }

            .form-control, .form-select {
                background: rgba(0,255,100,0.08);
                border-radius: 12px;
                border: 1px solid rgba(0,255,100,0.2);
                color: #eaffea;
            }

            .form-control::placeholder {
                color: #b7ffcc;
            }

            .table {
                color: #eaffea;
                border-radius: 15px;
                overflow: hidden;
            }

            .table thead {
                background: rgba(0, 255, 100, 0.2);
            }

            .table tbody tr {
                background: rgba(0,255,100,0.03);
                transition: 0.3s;
            }

            .table tbody tr:hover {
                background: rgba(0,255,100,0.1);
                transform: scale(1.01);
            }

            .btn-primary {
                background: #00c853;
                border: none;
                border-radius: 12px;
            }

            .btn-success {
                background: #00e676;
                border: none;
                border-radius: 12px;
            }

            .btn-warning {
                background: #aeea00;
                color: #000;
                border-radius: 12px;
            }

            .btn-danger {
                background: #ff1744;
                border-radius: 12px;
            }

            .search-bar {
                background: rgba(0,255,100,0.07);
                padding: 15px;
                border-radius: 20px;
                border: 1px solid rgba(0,255,100,0.2);
            }

            footer {
                text-align: center;
                margin-top: 30px;
                opacity: 0.6;
            }
        </style>
    </head>
    <!-- 🤖 CHATBOT UMATA -->
    <style>
        #chatbot {
            position: fixed;
            bottom: 20px;
            right: 20px;
            width: 300px;
            font-family: Arial;
            z-index: 9999;
        }

        #chat-header {
            background: #00e676;
            color: #000;
            padding: 10px;
            cursor: pointer;
            border-radius: 10px 10px 0 0;
            font-weight: bold;
        }

        #chat-body {
            display: none;
            background: #111;
            height: 300px;
            overflow-y: auto;
            padding: 10px;
            border: 1px solid #00e676;
        }

        #chat-input {
            width: 100%;
            border: none;
            padding: 8px;
        }

        .msg-user {
            text-align: right;
            color: #00e676;
        }

        .msg-bot {
            text-align: left;
            color: #fff;
        }
    </style>

    <div id="chatbot">
        <div id="chat-header" onclick="toggleChat()">🤖 UMATA BOT</div>
        <div id="chat-body">
            <div id="messages"></div>
            <input type="text" id="chat-input" placeholder="Escribe..." onkeypress="if (event.key === 'Enter')
                    enviarMensaje()">
        </div>
    </div>

    <script>
        function toggleChat() {
            let body = document.getElementById("chat-body");
            body.style.display = body.style.display === "none" ? "block" : "none";
        }

        function enviarMensaje() {
            let input = document.getElementById("chat-input");
            let mensaje = input.value.toLowerCase();

            if (mensaje.trim() === "")
                return;

            agregarMensaje("Tú", mensaje, "msg-user");

            let respuesta = responder(mensaje);

            setTimeout(() => {
                agregarMensaje("Bot", respuesta, "msg-bot");
            }, 500);

            input.value = "";
        }

        function agregarMensaje(usuario, texto, clase) {
            let div = document.createElement("div");
            div.className = clase;
            div.innerHTML = "<b>" + usuario + ":</b> " + texto;

            document.getElementById("messages").appendChild(div);
        }

        function responder(mensaje) {

            if (mensaje.includes("registrar")) {
                return "Para registrar un productor, haz clic en '+ Nuevo' en el listado.";
            }

            if (mensaje.includes("editar")) {
                return "Para editar, usa el botón ✏ en la tabla de productores.";
            }

            if (mensaje.includes("eliminar")) {
                return "Para eliminar, usa el botón 🗑 y confirma la acción.";
            }

            if (mensaje.includes("buscar")) {
                return "Puedes buscar productores usando el buscador en la parte superior.";
            }

            if (mensaje.includes("umata")) {
                return "UMATA es un sistema de gestión de productores agropecuarios.";
            }

            if (mensaje.includes("rol")) {
                return "El administrador puede crear, editar y eliminar. El productor solo consulta.";
            }

            return "No entendí 😅 intenta preguntar sobre registrar, editar, eliminar o UMATA.";
        }
    </script>
    <body>

        <div class="container mt-4">

            <h2>🌿 UMATA</h2>
            <a href="LogoutServlet" class="btn btn-danger btn-sm">Cerrar sesión</a>
            <!-- 🔍 Barra superior con buscador -->
            <div class="search-bar mb-4">
                <div class="d-flex justify-content-between flex-wrap gap-3 align-items-center">

                    <form action="ProductorServlet" method="get" class="d-flex gap-2 flex-wrap w-75">
                        <input type="hidden" name="accion" value="buscar">

                        <input type="text" name="termino" class="form-control"
                               placeholder="🔍 Buscar productor..."
                               value="<%= request.getAttribute("termino") != null ? request.getAttribute("termino") : ""%>">

                        <select name="tipoBusqueda" class="form-select" style="max-width: 180px;">
                            <option value="nombre">Nombre</option>
                            <option value="cedula">Cédula</option>
                        </select>

                        <button type="submit" class="btn btn-primary">Buscar</button>
                        <a href="ProductorServlet?accion=listar" class="btn btn-success">Limpiar</a>
                    </form>

                    <% if ("admin".equals(rol)) { %>
                    <a href="ProductorServlet?accion=nuevo" class="btn btn-success">
                        + Nuevo
                    </a>
                    <% } %>

                </div>
            </div>

            <!-- 📊 Tabla -->
            <div class="card p-4 shadow-lg">
                <div class="table-responsive">

                    <table class="table table-hover align-middle text-center">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Nombre</th>
                                <th>Cédula</th>
                                <th>Vereda</th>
                                <th>Teléfono</th>
                                <th>Producto</th>
                                <th>Hectáreas</th>
                                <th>Riego</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>

                        <tbody>
                            <%
                                List<Productor> productores = (List<Productor>) request.getAttribute("productores");
                                if (productores == null || productores.isEmpty()) {
                            %>
                            <tr>
                                <td colspan="9">No hay registros</td>
                            </tr>
                            <%
                            } else {
                                for (Productor p : productores) {
                            %>
                            <tr>
                                <td><%= p.getId()%></td>
                                <td><b><%= p.getNombres()%> <%= p.getApellidos()%></b></td>
                                <td><%= p.getCedula()%></td>
                                <td><%= p.getVereda()%></td>
                                <td><%= p.getTelefono()%></td>
                                <td><%= p.getProductoPrincipal()%></td>
                                <td><%= String.format("%.2f", p.getHectareas())%> ha</td>

                                <td>
                                    <% if (p.isTieneRiego()) { %>
                                    <span class="badge bg-success">✔</span>
                                    <% } else { %>
                                    <span class="badge bg-danger">✖</span>
                                    <% } %>
                                </td>

                                <td>
                                    <% if ("admin".equals(rol)) {%>
                                    <a href="ProductorServlet?accion=editar&id=<%= p.getId()%>"
                                       class="btn btn-warning btn-sm">✏</a>

                                    <a href="ProductorServlet?accion=confirmarEliminar&id=<%= p.getId()%>"
                                       class="btn btn-danger btn-sm">🗑</a>
                                    <% } %>
                                </td>
                            </tr>
                            <%
                                    }
                                }
                            %>
                        </tbody>
                    </table>

                </div>
            </div>

        </div>

        <footer>
            SENA · ADSO 2026
        </footer>

    </body>

</script>
</html>