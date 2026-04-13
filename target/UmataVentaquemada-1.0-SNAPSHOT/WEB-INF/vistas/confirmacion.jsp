<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.umataventaquemada.modelo.Productor"%>

<%
    Productor p = (Productor) request.getAttribute("productor");
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Confirmar Eliminación</title>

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
            margin: 0;
        }

        .card {
            background: rgba(0, 255, 100, 0.05);
            border-radius: 25px;
            backdrop-filter: blur(20px);
            border: 1px solid rgba(0,255,100,0.2);
            padding: 30px;
            text-align: center;
            width: 400px;
        }

        .btn-danger {
            background: #ff1744;
            border-radius: 12px;
            border: none;
        }

        .btn-secondary {
            border-radius: 12px;
        }

        h3 {
            margin-bottom: 15px;
        }

        p {
            margin-bottom: 25px;
            font-size: 1.1rem;
        }
    </style>
</head>

<body>

<div class="card">

    <h3>⚠ Confirmar Eliminación</h3>

    <p>
        ¿Seguro que deseas eliminar a:<br>
        <b><%= p.getNombres() %> <%= p.getApellidos() %></b>?
    </p>

    <div class="d-flex justify-content-center gap-3">

        <!-- 🔥 CONFIRMAR -->
        <a href="ProductorServlet?accion=eliminar&id=<%= p.getId() %>"
           class="btn btn-danger">
            Sí, eliminar
        </a>

        <!-- ❌ CANCELAR -->
        <a href="ProductorServlet?accion=listar"
           class="btn btn-secondary">
            Cancelar
        </a>

    </div>

</div>

</body>
</html>