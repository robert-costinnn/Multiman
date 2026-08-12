<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.io.IOException" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ include file="header.jspf" %>

<%
    // Verifică dacă există un cont în sesiune
    Object cont = session.getAttribute("cont");
    if (cont != null) {
        // Dacă contul există, redirect către index.jsp
        response.sendRedirect("index.jsp");
        return; // oprește procesarea paginii curente
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Multiman: Conectare</title>
<link rel="stylesheet" type="text/css" href="CSS/login.css">

</head>
<body>
	<div class="login-container">
	    <div class="login-box">
	        <h1>Conectare</h1>
	
	        <c:if test="${not empty sessionScope.loginError}">
	            <div class="error-message" style="width: 100%">
	                <c:out value="${fn:escapeXml(sessionScope.loginError)}"/>
	            </div>
	            <c:remove var="loginError" scope="session" />
	        </c:if>
	
	        <form action="verificare.jsp" method="post">
	            <input type="text" name="username" placeholder="Username" required>
	            <input type="password" name="parola" placeholder="Parola" required>
	            <input type="submit" value="Login">
	            <a class="auth-links" style="text-align: left" href="index.jsp">Inapoi la pagina principala</a>
	            <a class="auth-links" style="text-align: left" href="creareCont.jsp">Creează un cont nou</a>
	            <a class="auth-links" href="resetareParola.jsp">Ai uitat parola?</a>
	        </form>
	    </div>
    </div>
<%@ include file="footer.jspf" %>
</body>
</html>
