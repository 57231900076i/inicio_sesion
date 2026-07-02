<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String mensaje = (request.getAttribute("mensaje") != null) ? (String) request.getAttribute("mensaje") : "";
    String correoRegistro = (request.getAttribute("correoRegistro") != null) ? (String) request.getAttribute("correoRegistro") : "";
    String tipoMensaje = (request.getAttribute("tipoMensaje") != null) ? (String) request.getAttribute("tipoMensaje") : "error";
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Verifica tu correo</title>
        <link rel="stylesheet" type="text/css" href="alumnos.css">
    </head>
    <body>
        <% if (!mensaje.isEmpty()) { %>
        <p class="mensaje mensaje-<%= tipoMensaje %>"><b><%= mensaje %></b></p>
        <% } %>
        <div id="form_verificar" class="caja">
            <h2>Verifica tu correo</h2>
            <form method="post" action="SVerificar">
                <input type="hidden" name="accion"  value="Verificar" />
                <input type="email"  class="campo"  name="tfCorreo"          value="<%= correoRegistro %>"        placeholder="Correo" required />
                <input type="text"   class="campo"  name="tfCodigo"          placeholder="Código de verificación" required />
                <input type="submit" class="boton"  value="Verificar" />
            </form>
        </div>
    </body>
</html>