<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Alumno"%>
<%@page import="dao.DAOAlumno"%>

<%!
    DAOAlumno lista = new DAOAlumno();
    Alumno edit = null;
%>


<%
    edit = null;
    if (request.getAttribute("edit") != null)
    {
        edit = (Alumno) request.getAttribute("edit");
    }
%>    

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link rel="stylesheet" type="text/css" href="alumnos.css">
    </head>
   <div id="form_registro">
            <h2><%= (edit != null) ? "Modificar calificaciones" : "Registro de calificaciones"%></h2>
            <form method="post" action="SAlumno">
                <input type="hidden"  name="accion"   id="accion"   value="<%= (edit != null) ? "Modificar" : "Agregar"%>" />
                <input type="hidden"  name="tfNLOld"  id="tfNLOld"  value="<%= (edit != null) ? edit.getNL() : ""%>" />
                <input type="text"    name="tfNL"     id="tfNL"     value="<%= (edit != null) ? edit.getNL() : ""%>"     placeholder="NL"       required />
                <input type="text"    name="tfNombre" id="tfNombre" value="<%= (edit != null) ? edit.getNombre() : ""%>" placeholder="Nombre"   required />
                <input type="text"    name="tfPaterno" id="tfPaterno" value="<%= (edit != null) ? edit.getPaterno() : ""%>" placeholder="Paterno" required />
                <input type="text"    name="tfMaterno" id="tfMaterno" value="<%= (edit != null) ? edit.getMaterno() : ""%>" placeholder="Materno" required />
                <input type="submit"  value="<%= (edit != null) ? "Modificar" : "Agregar"%>" />
            </form>
        </div>

        <%=lista.mostrar()%>
    </body>
</html>
