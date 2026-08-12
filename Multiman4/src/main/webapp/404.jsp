<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="header.jspf" %>

<%
    String[] mesajeEroare = {
        "Am ciocanit, am gletuit dar din pacate pagina cautata nu a putut fi mesterita!",
        "Mesterul nostru specialist nu a reusit sa mestereasca pagina cautata!",
        "Pagina cautata nu poate fi mesterita!"
    };
    int idx = (int) (Math.random() * mesajeEroare.length);
    String mesajSelectat = mesajeEroare[idx];
%>

<!DOCTYPE html>
<html lang="ro">
<head>
    <meta charset="UTF-8">
    <title>404 - Pagina nu a fost găsită</title>
    <link rel="stylesheet" type="text/css" href="CSS/eroare404.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
@charset "UTF-8";
body {
    margin: 0;
    padding: 0;
    font-family: Arial, sans-serif;
    background-color: #f8f9fa;
    box-sizing: border-box;
    overflow-x: hidden; 
}
.error-page-container {
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: calc(100vh - 60px);
    background-color: #f8f9fa;
    padding: 40px 20px;
    font-family: Arial, sans-serif;
    box-sizing: border-box;
    text-align: center;
}

.error-box {
    background-color: #ffffff;
    padding: 40px 30px;
    max-width: 600px;
    border-radius: 10px;
    box-shadow: 0 0 15px rgba(0, 0, 0, 0.15);
}

.error-icon {
    font-size: 60px;
    color: #3a5a40;
    margin-bottom: 20px;
}

.error-title {
    font-size: 46px;
    color: #3a5a40;
    margin-bottom: 15px;
}

.error-text {
    font-size: 30px;
    color: #black;
    margin-bottom: 30px;
    line-height: 1.5;
}

.error-button {
    display: inline-block;
    padding: 15px 30px;
    background-color: #3a5a40;
    color: white;
    font-weight: 600;
    border-radius: 10px;
    text-decoration: none;
    font-size: 16px;
    box-shadow: 0 4px 6px rgba(0,0,0,0.1);
    transition: background-color 0.3s ease, transform 0.3s ease;
    border: none;
}

.error-button:hover {
    background-color: #567d59;
    transform: translateY(-3px);
    box-shadow: 0 6px 12px rgba(0,0,0,0.15);
}
</style>
</head>
<body>
    <div class="error-page-container">
        <div class="error-box">
            <i class="fas fa-exclamation-triangle error-icon"></i>
            <h1 class="error-title">Eroare 404</h1>
			<p class="error-text"><%= mesajSelectat %></p>
            <a href="index.jsp" class="error-button">
                <i class="fas fa-home"></i> Inapoi acasa
            </a>
        </div>
    </div>

<%@ include file="footer.jspf" %>
</body>
</html>
