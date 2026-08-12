<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="multiman.*" %>
<%@ page import="java.util.*" %>
<%@ include file="header.jspf" %>

<%
    // Verificare sesiune și rol admin
    String tipCont = (String) session.getAttribute("tipCont");
    if (tipCont == null || !tipCont.equals("admin")) {
        session.setAttribute("errorMessage", "Acces interzis. Doar adminii pot accesa această pagină.");
        response.sendRedirect("login.jsp");
        return;
    }

    // Obținere cereri în așteptare
    SpecializareDatabaseHelper helper = new SpecializareDatabaseHelper();
    List<Map<String, Object>> cereri = helper.getCereriInAsteptare();

    String errorMessage = (String) session.getAttribute("errorMessage");
    String successMessage = (String) session.getAttribute("successMessage");
    if (errorMessage != null) session.removeAttribute("errorMessage");
    if (successMessage != null) session.removeAttribute("successMessage");
%>

<!DOCTYPE html>
<html lang="ro">
<head>
    <meta charset="UTF-8">
    <title>Dashboard Admin - Specializări</title>
    <link rel="stylesheet" href="CSS/adminDashboard.css">
    <!-- Font Awesome pentru iconițe -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
<div class="admin-dashboard-container">
    <h1><i class="fas fa-user-shield"></i> Dashboard Admin</h1>

    <% if (errorMessage != null) { %>
        <div class="alert alert-error"><i class="fas fa-exclamation-circle"></i> <%= errorMessage %></div>
    <% } %>

    <% if (successMessage != null) { %>
        <div class="alert alert-success"><i class="fas fa-check-circle"></i> <%= successMessage %></div>
    <% } %>
    
    <section class="adauga-specializare">
        <h2><i class="fas fa-plus-circle"></i> Adaugă Specializare Nouă</h2>
        <form method="post" action="adaugaSpecializare.jsp" class="form-adauga-specializare">
            <div class="form-group">
                <label for="numeSpecializare"><i class="fas fa-tag"></i> Nume Specializare:</label>
                <input type="text" id="numeSpecializare" name="numeSpecializare" required placeholder="Introduceți numele specializării">
            </div>
            <button type="submit" class="btn-adauga"><i class="fas fa-save"></i> Adaugă Specializarea</button>
        </form>
    </section>
    
    <section class="cereri-specializari">
        <h2><i class="fas fa-clock"></i> Cereri Specializări Noi (în așteptare)</h2>

        <% if (!cereri.isEmpty()) { %>
            <table class="tabel-cereri">
                <thead>
                    <tr>
                        <th><i class="fas fa-user-tie"></i> Nume Meșter</th>
                        <th><i class="fas fa-certificate"></i> Specializare</th>
                        <th><i class="fas fa-file-alt"></i> Document</th>
                        <th><i class="fas fa-cogs"></i> Acțiuni</th>
                    </tr>
                </thead>
                <tbody>
                <% for (Map<String, Object> cerere : cereri) { %>
                    <tr>
                        <td><i class="fas fa-user"></i> <%= cerere.get("numeMester") %></td>
                        <td><i class="fas fa-tag"></i> <%= cerere.get("denumire") %></td>
                        <td>
                            <form method="get" action="downloadDocument.jsp" target="_blank">
                                <input type="hidden" name="idMester" value="<%= cerere.get("idMester") %>">
                                <input type="hidden" name="idSpecializare" value="<%= cerere.get("idSpecializare") %>">
                                <button type="submit" class="btn-doc"><i class="fas fa-download"></i> Descarcă</button>
                            </form>
                        </td>
                        <td>
                            <form method="post" action="aprobareCerere.jsp" style="display:inline;">
                                <input type="hidden" name="idMester" value="<%= cerere.get("idMester") %>">
                                <input type="hidden" name="idSpecializare" value="<%= cerere.get("idSpecializare") %>">
                                <button type="submit" name="act" value="accepta" class="btn-accept"><i class="fas fa-check"></i> Acceptă</button>
                                <button type="submit" name="act" value="respinge" class="btn-reject"><i class="fas fa-times"></i> Respinge</button>
                            </form>
                        </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        <% } else { %>
            <p><i class="fas fa-inbox"></i> Nu există cereri noi în așteptare.</p>
        <% } %>
    </section>

</div>

<%@ include file="footer.jspf" %>
</body>
</html>