<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ include file="header.jspf" %>
<%@ page import="multiman.*" %>
<%@ page import="java.util.*" %>

<%
    // Preluare ID anunț din parametru
    String idAnuntParam = request.getParameter("id");
    if (idAnuntParam == null || idAnuntParam.isEmpty()) {
        response.sendRedirect("vizualizareAnunturi.jsp");
        return;
    }

    int idAnunt;
    try {
        idAnunt = Integer.parseInt(idAnuntParam);
    } catch (NumberFormatException e) {
        response.sendRedirect("vizualizareAnunturi.jsp");
        return;
    }

    // Preluare tip cont din sesiune (ex: "admin", "mester", etc)
    String tipCont = (String) session.getAttribute("tipCont");

    // Preluare obiect meșter din sesiune (dacă există)
    Object mesterObj = session.getAttribute("mester");

    // Dacă nu e nici meșter nici admin, redirecționăm la login
    if (mesterObj == null && (tipCont == null || !tipCont.equals("admin"))) {
        response.sendRedirect("login.jsp");
        return;
    }

    Mester mester = null;
    int idMester = -1;
    if (mesterObj != null) {
        mester = (Mester) mesterObj;
        idMester = mester.getIdMester();
    }

    AnunturiDatabaseHelper anuntHelper = new AnunturiDatabaseHelper();
    Map<String, Object> anunt = anuntHelper.getAnuntById(idAnunt);

    // Verificare dacă anunțul există
    if (anunt == null) {
        response.sendRedirect("vizualizareAnunturi.jsp");
        return;
    }

    // Verificare acces:
    // - admin poate edita oricare anunț
    // - meșter doar anunțurile proprii
    if (!"admin".equals(tipCont)) {
        Object idMesterAnunt = anunt.get("idMester");
        if (idMesterAnunt == null || !idMesterAnunt.equals(idMester)) {
            response.sendRedirect("vizualizareAnunturi.jsp");
            return;
        }
    }

    request.setAttribute("anunt", anunt);

    // Preluare mesaje de eroare/succes din sesiune
    String errorMessage = (String) session.getAttribute("errorMessage");
    String successMessage = (String) session.getAttribute("successMessage");

    if (errorMessage != null) {
        session.removeAttribute("errorMessage");
    }
    if (successMessage != null) {
        session.removeAttribute("successMessage");
    }
%>

<!DOCTYPE html>
<html lang="ro">
<head>
    <meta charset="UTF-8">
    <title>Multiman: Editare ${fn:escapeXml(anunt.titlu)}</title>
    <link rel="stylesheet" type="text/css" href="CSS/detaliiAnunt.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
        .edit-form {
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            margin-top: 20px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        .form-control {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
        }
        textarea.form-control {
            min-height: 150px;
        }
        .button-submit {
            background-color: #3a5a40;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
        }
        .button-submit:hover {
            background-color: #2d4532;
        }
        .readonly-field {
            background-color: #f5f5f5;
            cursor: not-allowed;
        }
    </style>
</head>
<body>
<div class="page-container">
    <div class="anunt-detalii-container">
        <div class="anunt-header">
            <h1 class="anunt-titlu">Editare: ${fn:escapeXml(anunt.titlu)}</h1>
            <span class="anunt-categorie">${fn:escapeXml(anunt.specializare)}</span>
        </div>
        
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-error">${errorMessage}</div>
        </c:if>
        
        <c:if test="${not empty successMessage}">
            <div class="alert alert-success">${successMessage}</div>
        </c:if>
        
        <form action="procesareEditareAnunt.jsp" method="post" class="edit-form">
            <input type="hidden" name="idAnunt" value="${anunt.idAnunt}">
            
            <div class="form-group">
                <label for="titlu"><i class="fas fa-heading"></i> Titlu anunț</label>
                <input type="text" id="titlu" name="titlu" class="form-control" 
                       value="${fn:escapeXml(anunt.titlu)}" required>
            </div>
            
            <div class="form-group">
                <label for="descriere"><i class="fas fa-align-left"></i> Descriere</label>
                <textarea id="descriere" name="descriere" class="form-control" required>${fn:escapeXml(anunt.descriere)}</textarea>
            </div>
            
            <div class="form-group">
                <label for="pretOra"><i class="fas fa-money-bill-wave"></i> Preț pe oră (RON)</label>
                <input type="number" id="pretOra" name="pretOra" class="form-control" 
                       value="${anunt.pretOra}" step="0.01" min="0" required>
            </div>
            
            <button type="submit" class="button-submit">
                <i class="fas fa-save"></i> Salvează modificările
            </button>
        </form>
    </div>
</div>
<%@ include file="footer.jspf" %>
</body>
</html>
