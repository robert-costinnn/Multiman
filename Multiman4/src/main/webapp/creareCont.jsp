<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ include file="header.jspf" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Multiman: Creare cont nou</title>
    <link rel="stylesheet" type="text/css" href="CSS/creareCont.css">
</head>
<body>
	<div class="login-container">
	    <div class="register-box">
	        <h1>Creare cont nou</h1>
	
	        <c:if test="${not empty errorMessage}">
	            <div class="error-message">
	                ${fn:escapeXml(errorMessage)}
	            </div>
	            <c:remove var="errorMessage" scope="session" />
	        </c:if>
	
	       <form action="procesareInregistrare.jsp" method="post">
			    <div class="form-columns">
			        <div class="sectiune-register">
			            <select name="tipCont" class="listaTipCont" required>
			                <option value="">Selecteaza tipul de cont</option>
			                <option value="client">Client</option>
			                <option value="mester">Mester</option>
			            </select>
			            <input type="text" name="username" placeholder="Username" required>
			            <input type="text" name="nume" placeholder="Nume" required>
			            <input type="text" name="prenume" placeholder="Prenume" required>
			        </div>
			
			        <div class="sectiune-register">
			            <input type="email" name="email" placeholder="Email" required>
			            <input type="password" name="parola" placeholder="Parola" required>
			            <input type="password" name="confirma-parola" placeholder="Confirma parola" required>
			            <input type="text" name="telefon" placeholder="Telefon" required>
			        </div>
			    </div>
			
			    <input type="submit" value="Creeaza cont">
			</form>
			<div class="auth-links-container">
			    <a class="auth-links" href="index.jsp">Inapoi la pagina principala</a>
			    <a class="auth-links" href="login.jsp">Ai deja cont? Conecteaza-te</a>
			</div>
	    </div>
    </div>
<%@ include file="footer.jspf" %>
</body>
</html>
