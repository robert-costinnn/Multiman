<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="multiman.*, java.util.*" %>
<%@ include file="header.jspf" %>

<%
    Cont cont = (Cont) session.getAttribute("cont");
    if (cont == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    ContDatabaseHelper dbHelper = new ContDatabaseHelper();
    Mester mester = null;
    try {
        Object userDetails = dbHelper.getUserDetails(cont.getIdCont());
        if (userDetails instanceof Mester) {
            mester = (Mester) userDetails;
        } else {
            response.sendRedirect("error.jsp?message=Doar+meșterii+pot+adăuga+adresă");
            return;
        }
    } catch (Exception e) {
        response.sendRedirect("error.jsp?message=Eroare+la+obținerea+datelor+meșterului");
        return;
    }

    String mesaj = request.getParameter("mesaj");
    MesterDatabaseHelper mesterHelper = new MesterDatabaseHelper();
    List<Map<String, String>> adreseMester = mesterHelper.getAdresePentruMester(mester.getIdMester());
    request.setAttribute("adreseMester", adreseMester);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Adaugă adresă</title>
    <link rel="stylesheet" href="CSS/adaugaAdresa.css">
    <!-- Font Awesome pentru iconițe -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
</head>
<body>
    <div class="address-container">
        <div class="address-card">
            <div class="address-header">
                <h1><i class="fas fa-map-marker-alt"></i> Adauga adresa</h1>
                <p class="address-subtitle">Introdu zonele in care iti desfasori activitatea</p>
            </div>

            <% if (mesaj != null && !mesaj.isEmpty()) { %>
                <div class="alert <%= mesaj.toLowerCase().contains("succes") ? "alert-success" : "alert-error" %>">
                    <i class="fas <%= mesaj.toLowerCase().contains("succes") ? "fa-check-circle" : "fa-exclamation-circle" %>"></i> <%= mesaj %>
                </div>
            <% } %>

            <form action="procesareAdaugareAdresa.jsp" method="post" class="address-form">
                <input type="hidden" name="idMester" value="<%= mester.getIdMester() %>" />
				<div class="form-group">
				    <label for="idAdresa"><i class="fa-solid fa-magnifying-glass"></i> Adresele tale</label>
				    <select id="idAdresa" name="idAdresa" class="input-text" required>
				        <c:forEach items="${adreseMester}" var="adresa">
				            <option value="${adresa.id}">${adresa.strada}, ${adresa.localitate}, ${adresa.judet}</option>
				        </c:forEach>
				    </select>
				</div>

                
                <div class="form-group">
                    <label for="judet"><i class="fas fa-location"></i> Judet:</label>
                    <input type="text" id="judet" name="judet" required placeholder="Introdu judetul" />
                </div>

                <div class="form-group">
                    <label for="localitate"><i class="fa-solid fa-city"></i> Localitate:</label>
                    <input type="text" id="localitate" name="localitate" required placeholder="Introdu localitatea" />
                </div>

                <div class="form-group">
                    <label for="strada"><i class="fa-solid fa-road"></i> Strada si numar:</label>
                    <input type="text" id="strada" name="strada" required placeholder="Introdu strada si numarul" />
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn-save">
                        <i class="fas fa-save"></i> Salveaza adresa
                    </button>
                    <a href="profil.jsp?username=${cont.username}" class="btn-cancel">
                        <i class="fas fa-times"></i> Anuleaza
                    </a>
                </div>
            </form>
        </div>
    </div>

<%@ include file="footer.jspf" %>
</body>
</html>