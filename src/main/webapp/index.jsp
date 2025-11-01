<%-- 
    Document   : index
    Created on : Oct 31, 2025, 6:53:08 PM
    Author     : pedro
--%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Pokedex</title>
        <link rel="stylesheet" href="styles.css">

    </head>
    <body>
        <div class="container">
        <h1>Agregar nuevo Pokemon</h1>
        <form action="pokemones" method="POST" class="form">
            <label>Nombre:</label>
            <input type="text" name="nombre">

            <label>Número:</label>
            <input type="text" name="numero">

            <label>Tipo:</label>
            <input type="text" name="tipo">

            <label>URL de Imagen:</label>
            <input type="text" name="imagen">

            <button type="submit">Agregar</button>
        </form>
        <c:if test="${error != null}">
            <span><c:out value="${error}"/></span>
        </c:if>
    </div>
    </body>
</html>
