<%-- 
    Document   : pokemones
    Created on : Oct 31, 2025, 7:00:03 PM
    Author     : pedro
--%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<link rel="stylesheet" href="styles.css">

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <div class="container">
            <h1>Pokemones Registrados</h1>

            <c:if test="${empty pokemones}">
                <p>No hay Pokemon registrados todavía.</p>
            </c:if>

            <c:if test="${not empty pokemones}">
                <table>
                    <thead>
                        <tr>
                            <th>Número</th>
                            <th>Nombre</th>
                            <th>Tipo</th>
                            <th>Imagen</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="p" items="${pokemones}">
                            <tr>
                                <td>${p[1]}</td>  
                                <td>${p[0]}</td>  
                                <td>${p[2]}</td>  
                                <td><img src="${p[3]}"" width="100"></td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:if>

            <br>
            <a href="index.jsp">Agregar otro Pokemon</a>
        </div>
    </body>
</html>
