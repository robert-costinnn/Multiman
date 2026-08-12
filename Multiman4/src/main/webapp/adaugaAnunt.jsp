<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="header.jspf" %>
<%@ page import="multiman.*" %>
<%@ page import="java.util.*" %>

<%
    // Ia obiectul 'mester' din sesiune
    Object mesterObj = session.getAttribute("mester");
    if (mesterObj == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Se face cast la tipul Mester (presupun că clasa ta se numește Mester)
    Mester mester = (Mester) mesterObj;
    int idMester = mester.getIdMester();

    AnunturiDatabaseHelper anuntHelper = new AnunturiDatabaseHelper();
    SpecializareDatabaseHelper specializareHelper = new SpecializareDatabaseHelper();
    MesterDatabaseHelper mesterHelper = new MesterDatabaseHelper();

    List<Map<String, String>> adreseMester = mesterHelper.getAdresePentruMester(idMester);
    List<Specializare> specializari = specializareHelper.getSpecializari();

    request.setAttribute("adreseMester", adreseMester);
    request.setAttribute("specializari", specializari);

    // Preluare mesaje de eroare/succes din sesiune, apoi ștergere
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
<html>
<head>
    <title>Multiman: Adauga Anunt</title>
    <link rel="stylesheet" type="text/css" href="CSS/adaugaAnunt.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>
    <div class="form-container">
        <h1 class="form-title" style="color: #3a5a40">
            <i class="fas fa-plus-circle" style="color: #3a5a40"></i> Adauga Anunt Nou
        </h1>
        
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-error">${errorMessage}</div>
        </c:if>
        
        <c:if test="${not empty successMessage}">
            <div class="alert alert-success">${successMessage}</div>
        </c:if>
        
        <form action="procesareAdaugareAnunt.jsp" method="post">
            <div class="form-group">
                <label for="titlu"><i class="fas fa-heading" style="margin-top: 10px;"></i> Titlu anunt</label>
                <input type="text" id="titlu" name="titlu" class="form-control" placeholder="Ex: Instalator" required>
            </div>
            
            <div class="form-group">
                <label for="descriere"><i class="fas fa-align-left" style="margin-top: 10px;"></i> Descriere</label>
                <textarea id="descriere" name="descriere" class="form-control" style="height: 400px;" placeholder="Descrie serviciile tale..."></textarea>
            </div>
            
            <div class="form-group">
                <label for="pret"><i class="fas fa-money-bill-wave" style="margin-top: 10px;"></i> Pret pe ora (RON)</label>
                <input type="number" id="pret" name="pret" class="form-control" step="0.01" min="0" placeholder="Ex: 10.00" required>
            </div>
            
            <div class="form-group">
                <label for="idAdresa"><i class="fas fa-map-marker-alt" style="margin-top: 10px;"></i> Locatie</label>
                <div class="select-wrapper">
                    <select id="idAdresa" name="idAdresa" class="form-control" required>
                        <option value="">Selecteaza o adresa</option>
                        <c:forEach items="${adreseMester}" var="adresa">
                            <option value="${adresa.id}">${adresa.strada}, ${adresa.localitate}, ${adresa.judet}</option>
                        </c:forEach>
                    </select>
                </div>
            </div>
            
            <div class="form-group">
                <label for="idCategorie"><i class="fas fa-tags" style="margin-top: 10px;"></i> Categorie</label>
                <div class="select-wrapper">
                    <select id="idCategorie" name="idCategorie" class="form-control" required>
                        <option value="">Selecteaza o categorie</option>
                        <c:forEach items="${specializari}" var="specializare">
                            <option value="${specializare.idSpecializare}">${specializare.denumire}</option>
                        </c:forEach>
                    </select>
                </div>
            </div>
            
            <button type="submit" class="btn-submit" style="margin-top: 30px;">
                <i class="fas fa-paper-plane"></i> Publica Anunt
            </button>
        </form>
    </div>
<%@ include file="footer.jspf" %>
</body>
</html>
