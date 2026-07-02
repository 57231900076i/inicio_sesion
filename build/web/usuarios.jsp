<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Sesion"%>
<%@page import="dao.DAOUsuarios"%>
<%
    Sesion usuario = (Sesion) session.getAttribute("usuario");
    if (usuario == null)
    {
        response.sendRedirect("SSesion.jsp");
        return;
    }
    if (usuario.getRol() != 2)
    {
        response.sendRedirect("SAlumno");
        return;
    }
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
%>
<%!
    DAOUsuarios dao = new DAOUsuarios();
%>
<%
    String mensaje = (request.getAttribute("mensaje") != null) ? (String) request.getAttribute("mensaje") : "";
    String tipoMensaje = (request.getAttribute("tipoMensaje") != null) ? (String) request.getAttribute("tipoMensaje") : "error";
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Usuarios</title>
        <link rel="stylesheet" type="text/css" href="alumnos.css">
    </head>
    <body>
        <% if (!mensaje.isEmpty()) { %>
        <p class="mensaje mensaje-<%= tipoMensaje %>"><b><%= mensaje %></b></p>
        <% } %>
        <p><a href="SLogout" class="salir">Cerrar sesión</a></p>
        <%= dao.mostrarUsuarios() %>
    </body>
</html>