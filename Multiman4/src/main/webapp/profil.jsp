<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="multiman.*, java.util.*" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ include file="header.jspf" %>

<%
    String username = request.getParameter("username");
    if (username == null || username.trim().isEmpty()) {
        response.sendRedirect("error.jsp?message=Lipsește+parametrul+username!");
        return;
    }

    ContDatabaseHelper dbHelper = new ContDatabaseHelper();
    Cont cont = null;
    Object userDetails = null;

    try {
        cont = dbHelper.getContByUsername(username);
        if (cont == null) {
            response.sendRedirect("index.jsp");
            return;
        }
        userDetails = dbHelper.getUserDetails(cont.getIdCont());
    } catch (Exception e) {
        response.sendRedirect("error.jsp?message=Eroare+la+accesarea+bazei+de+date!");
        return;
    }

    Cont contSession = (Cont) session.getAttribute("cont");
    boolean isOwner = contSession != null && contSession.getUsername().equals(cont.getUsername());
    boolean isMester = userDetails instanceof Mester;
    boolean isAdmin = dbHelper.esteAdmin(cont.getIdCont());

    // Pregătim numele complet pentru afișare
    String numeComplet = "";
    if (userDetails instanceof Mester) {
        Mester m = (Mester) userDetails;
        numeComplet = m.getNume() + " " + m.getPrenume();
    } else if (userDetails instanceof Client) {
        Client c = (Client) userDetails;
        numeComplet = c.getNume() + " " + c.getPrenume();
    }

    request.setAttribute("numeComplet", numeComplet);
    request.setAttribute("cont", cont);
    request.setAttribute("isOwner", isOwner);
    request.setAttribute("isMester", isMester);
    request.setAttribute("isAdmin", isAdmin);

    // Data inregistrarii ca String formatat
    java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("dd.MM.yyyy");
    String dataInregistrareFormatted = sdf.format(cont.getDataInregistrare());
    request.setAttribute("dataInregistrareFormatted", dataInregistrareFormatted);
%>

<!DOCTYPE html>
<html lang="ro">
<head>
    <title>Multiman: Profil - <c:out value="${fn:escapeXml(cont.username)}"/></title>
    <link rel="stylesheet" type="text/css" href="CSS/profil.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <meta name="viewport" content="width=device-width, initial-scale=1">
</head>
<body>

<c:choose>
    <c:when test="${isAdmin and not isOwner}">
        <div class="profile-container">
            <div class="profile-header">
                <h1>Profilul cautat este al unui administrator si nu poate fi vizualizat!</h1>
            </div>
        </div>
    </c:when>
    <c:otherwise>
        <div class="profile-container">
            <div class="profile-header">

                <h1>Profilul utilizatorului: <c:out value="${fn:escapeXml(cont.username)}"/></h1>
                <div class="user-badge 
                    <c:choose>
                        <c:when test="${isAdmin}">admin</c:when>
                        <c:when test="${isMester}">mester</c:when>
                        <c:otherwise>client</c:otherwise>
                    </c:choose>">
                    <c:choose>
                        <c:when test="${isAdmin}">Administrator</c:when>
                        <c:when test="${isMester}">Mester</c:when>
                        <c:otherwise>Client</c:otherwise>
                    </c:choose>
                </div>

            </div>

            <div class="profile-grid">
                <div class="profile-card">
                    <div class="card-header">
                        <i class="fas fa-id-card"></i> Informatii personale
                    </div>
                    <div class="card-body">
                        <div class="info-item">
                            <span class="label"><i class="fas fa-user"></i> Nume complet</span>
                            <span class="value"><c:out value="${fn:escapeXml(numeComplet)}"/></span>
                        </div>
                        <div class="info-item">
                            <span class="label"><i class="fas fa-envelope"></i> Email</span>
                            <span class="value"><c:out value="${fn:escapeXml(cont.email)}"/></span>
                        </div>
                        <div class="info-item">
                            <span class="label"><i class="fas fa-phone"></i> Telefon</span>
                            <span class="value"><c:out value="${fn:escapeXml(cont.telefon)}"/></span>
                        </div>
                        <div class="info-item">
                            <span class="label"><i class="fas fa-calendar-alt"></i> Data inregistrarii</span>
                            <span class="value"><c:out value="${dataInregistrareFormatted}"/></span>
                        </div>
                    </div>
                </div>

                <c:if test="${isMester}">
                    <div class="profile-card">
                        <div class="card-header">
                            <i class="fa-solid fa-comments"></i> Review-uri
                        </div>
                        <!-- Aici poți adăuga logica pentru afișarea review-urilor -->
                    </div>
                </c:if>

                <c:if test="${isOwner}">
                    <div class="profile-card">
                        <div class="card-header">
                            <i class="fas fa-user-circle"></i> Panou administrare cont
                        </div>
                        <div class="card-body">
                            <div class="info-item">
                                <a href="editeazaProfil.jsp" class="edit-btn">
                                    <i class="fas fa-pencil-alt"></i> Editeaza datele
                                </a>
                            </div>
                            <c:if test="${isMester}">
                                <div class="info-item">
                                    <a href="adaugaAdresa.jsp" class="edit-btn">
                                        <i class="fas fa-plus-circle"></i> Adauga adresa
                                    </a>
                                </div>
                                <div class="info-item">
                                    <a href="editeazaProfil.jsp" class="edit-btn">
                                        <i class="fa-solid fa-screwdriver-wrench"></i> Solicita specializare noua
                                    </a>
                                </div>
                            </c:if>
                        </div>
                    </div>
                </c:if>
            </div>
        </div>
    </c:otherwise>
</c:choose>

<%@ include file="footer.jspf" %>

</body>
</html>
