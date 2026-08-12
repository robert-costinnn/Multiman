<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ include file="header.jspf" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Multiman: Resetare Parola</title>
<link rel="stylesheet" type="text/css" href="CSS/resetareParola.css">

</head>
<body>
	<div class="login-container" style="margin-top: 30px;">
	    <div class="reset-box">
	        <h1>Resetare parola</h1>
	
	        <c:if test="${not empty sessionScope.resetError}">
	            <div class="error-message">
	                <c:out value="${fn:escapeXml(sessionScope.resetError)}" />
	            </div>
	            <c:remove var="resetError" scope="session" />
	        </c:if>
	
	        <form action="modificareParola.jsp" method="post">
	            <input type="email" name="email" placeholder="Email" required>
	            <input type="password" name="parolaNoua" placeholder="Parola nouă" required>
	            <input type="password" name="confirmaParola" placeholder="Confirmă parola" required>
	            <input type="submit" value="Resetează parola">
	        </form>
	        <a class="auth-links" style="text-align: left" href="index.jsp">Inapoi la pagina principala</a>
	        <a class="auth-links" href="login.jsp">Conecteaza-te</a>
	        <a class="auth-links" href="creareCont.jsp">Creează un cont nou</a>
	    </div>
    </div>
<%@ include file="footer.jspf" %>
</body>
</html>
