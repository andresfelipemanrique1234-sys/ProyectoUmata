<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <title>UMATA Login</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

        <style>
            body {
                background: linear-gradient(135deg, #000000, #0f2f1f);
                font-family: "Segoe UI", sans-serif;
                color: #eaffea;
                height: 100vh;
                display: flex;
                align-items: center;
                justify-content: center;
            }

            .card {
                background: rgba(0, 255, 100, 0.05);
                border-radius: 25px;
                backdrop-filter: blur(20px);
                border: 1px solid rgba(0,255,100,0.2);
                padding: 40px;
                width: 350px;
                text-align: center;
            }

            .form-control, .form-select {
                border-radius: 10px;
            }

            .btn-custom {
                background: #00e676;
                border: none;
                border-radius: 12px;
                color: #000;
                font-weight: bold;
            }
        </style>

        <script>
            function mostrarCedula() {
                var rol = document.getElementById("rol").value;
                var campo = document.getElementById("campoCedula");

                if (rol === "admin") {
                    campo.style.display = "block";
                } else {
                    campo.style.display = "block"; // también para productor si quieres pedirla siempre
                }
            }
        </script>
    </head>

    <body>

        <div class="card">

            <h2>🌿 UMATA</h2>
            <p>Inicio de sesión</p>

            <% if (request.getAttribute("error") != null) {%>
            <div class="alert alert-danger">
                <%= request.getAttribute("error")%>
            </div>
            <% } %>

            <form action="LoginServlet" method="post">

                <div class="mb-3">
                    <select name="rol" id="rol" class="form-select" onchange="mostrarCedula()" required>
                        <option value="">Seleccione rol</option>
                        <option value="admin">Administrador</option>
                        <option value="consulta">Productor</option>
                    </select>
                </div>

                <!-- 🔥 CÉDULA -->
                <div class="mb-3" id="campoCedula" style="display:none;">
                    <input type="text" name="cedula" class="form-control" placeholder="Ingrese su cédula" required>
                </div>

                <button class="btn btn-custom w-100">Ingresar</button>
            </form>

            <hr>
            <% if (request.getAttribute("error") != null) {%>
            <div class="alert alert-danger">
                <%= request.getAttribute("error")%>
            </div>
            <% }%>
            <small>
                Admin autorizado: 1021675982
            </small>

        </div>

    </body>
</html>