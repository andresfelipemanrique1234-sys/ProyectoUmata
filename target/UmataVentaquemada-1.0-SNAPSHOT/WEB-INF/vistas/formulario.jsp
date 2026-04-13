<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.umataventaquemada.modelo.Productor"%>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <%
            Productor productor = (Productor) request.getAttribute("productor");
            Boolean modoEdicion = (Boolean) request.getAttribute("modoEdicion");
            if (productor == null) {
                productor = new Productor();
            }
            if (modoEdicion == null) {
                modoEdicion = false;
            }
            String titulo = modoEdicion ? "Editar Productor" : "Registrar Nuevo Productor";
            String accion = modoEdicion ? "actualizar" : "insertar";
        %>

        <title>UMATA Ventaquemada — <%= titulo%></title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

        <style>
            body {
                background: linear-gradient(135deg, #000000, #0f2f1f);
                font-family: "Segoe UI", sans-serif;
                color: #eaffea;
            }

            header {
                background: rgba(0,255,100,0.08);
                backdrop-filter: blur(15px);
                padding: 25px;
                text-align: center;
                border-bottom: 1px solid rgba(0,255,100,0.2);
            }

            h2 {
                margin: 0;
                font-weight: bold;
            }

            header p {
                margin: 5px 0 0;
                opacity: 0.7;
            }

            .card {
                background: rgba(0,255,100,0.05);
                border-radius: 25px;
                backdrop-filter: blur(20px);
                border: 1px solid rgba(0,255,100,0.2);
            }

            .card-header {
                background: transparent;
                border-bottom: 1px solid rgba(0,255,100,0.2);
                font-size: 1.3rem;
                font-weight: bold;
                text-align: center;
                color: #ffffff;
            }

            /* 🔥 LABELS EN BLANCO */
            label {
                font-weight: 600;
                margin-bottom: 5px;
                color: #ffffff;
            }

            /* 🔥 CAMPOS */
            .form-control, .form-select, textarea {
                background: #ffffff;
                color: #000;
                border-radius: 12px;
                border: 1px solid rgba(0,255,100,0.3);
            }

            .form-control:focus, .form-select:focus, textarea:focus {
                box-shadow: 0 0 0 2px #00e676;
            }

            .form-select option {
                color: #000;
                background: #fff;
            }

            .form-control::placeholder {
                color: #333;
            }

            .btn-success {
                background: #00e676;
                border: none;
                border-radius: 12px;
                color: #000;
                font-weight: bold;
            }

            .btn-success:hover {
                background: #00c853;
            }

            .btn-secondary {
                border-radius: 12px;
            }

            .form-check-input {
                background-color: #fff;
                border: 1px solid #00e676;
            }

            .form-check-input:checked {
                background-color: #00e676;
            }

            .form-check-label {
                color: #ffffff;
            }

            footer {
                text-align: center;
                margin-top: 30px;
                font-size: 0.8rem;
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

        <header>
            <h2>🌿 UMATA</h2>
            <p>Sistema de Registro de Productores Agropecuarios</p>
        </header>

        <div class="container my-5" style="max-width: 850px;">
            <div class="card shadow-lg">

                <div class="card-header">
                    <%= titulo%>
                </div>

                <div class="card-body">

                    <form action="ProductorServlet" method="post">

                        <input type="hidden" name="accion" value="<%= accion%>">
                        <% if (modoEdicion) {%>
                        <input type="hidden" name="id" value="<%= productor.getId()%>">
                        <% }%>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label>Nombres *</label>
                                <input type="text" class="form-control" name="nombres" required
                                       value="<%= productor.getNombres() != null ? productor.getNombres() : ""%>">
                            </div>
                            <div class="col-md-6">
                                <label>Apellidos *</label>
                                <input type="text" class="form-control" name="apellidos" required
                                       value="<%= productor.getApellidos() != null ? productor.getApellidos() : ""%>">
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label>Cédula *</label>
                                <input type="text" class="form-control" name="cedula" required
                                       value="<%= productor.getCedula() != null ? productor.getCedula() : ""%>">
                            </div>
                            <div class="col-md-6">
                                <label>Teléfono *</label>
                                <input type="text" class="form-control" name="telefono" required
                                       value="<%= productor.getTelefono() != null ? productor.getTelefono() : ""%>">
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label>Vereda *</label>
                                <select class="form-select" name="vereda" required>
                                    <option value="">Seleccione</option>
                                    <%
                                        String[] veredas = {"Centro", "Gaunza Arriba", "Gaunza Abajo", "Paramo", "Otra"};
                                        for (String v : veredas) {
                                            String sel = v.equals(productor.getVereda()) ? "selected" : "";
                                    %>
                                    <option <%=sel%>><%=v%></option>
                                    <% }%>
                                </select>
                            </div>

                            <div class="col-md-6">
                                <label>Correo</label>
                                <input type="email" class="form-control" name="correo"
                                       value="<%= productor.getCorreo() != null ? productor.getCorreo() : ""%>">
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label>Producto *</label>
                                <select class="form-select" name="productoPrincipal" required>
                                    <option value="">Seleccione</option>
                                    <option>papa</option>
                                    <option>cebolla</option>
                                    <option>zanahoria</option>
                                </select>
                            </div>

                            <div class="col-md-6">
                                <label>Hectáreas *</label>
                                <input type="number" class="form-control" name="hectareas" required
                                       value="<%= productor.getHectareas()%>">
                            </div>
                        </div>

                        <div class="mb-3 form-check">
                            <input type="checkbox" class="form-check-input" name="tieneRiego"
                                   <%= productor.isTieneRiego() ? "checked" : ""%>>
                            <label class="form-check-label">Tiene riego</label>
                        </div>

                        <div class="mb-3">
                            <label>Observaciones</label>
                            <textarea class="form-control" name="observaciones"><%= productor.getObservaciones() != null ? productor.getObservaciones() : ""%></textarea>
                        </div>

                        <div class="d-flex justify-content-end gap-3">
                            <a href="ProductorServlet?accion=listar" class="btn btn-secondary">Cancelar</a>
                            <button class="btn btn-success">
                                <%= modoEdicion ? "Actualizar" : "Registrar"%>
                            </button>
                        </div>

                    </form>

                </div>
            </div>
        </div>

        <footer>
            SENA · ADSO 2026
        </footer>

    </body>
</html>