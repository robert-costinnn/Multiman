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
    Object userDetails = null;

    try {
        cont = dbHelper.getContByUsername(cont.getUsername());
        if (cont == null) {
            response.sendRedirect("error.jsp?message=Utilizatorul+nu+a+fost+găsit!");
            return;
        }
        userDetails = dbHelper.getUserDetails(cont.getIdCont());
    } catch (Exception e) {
        response.sendRedirect("error.jsp?message=Eroare+la+accesarea+bazei+de+date!");
        return;
    }

    String nume = "", prenume = "";
    if (userDetails instanceof Mester) {
        Mester m = (Mester) userDetails;
        nume = m.getNume();
        prenume = m.getPrenume();
    } else if (userDetails instanceof Client) {
        Client c = (Client) userDetails;
        nume = c.getNume();
        prenume = c.getPrenume();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Editare profil</title>
    <link rel="stylesheet" type="text/css" href="CSS/editeazaProfil.css">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
</head>
<body>
    <div class="profile-edit-container">
        <div class="profile-card">
            <div class="profile-header">
                <h1><i class="fas fa-user-edit"></i> Editare profil</h1>
                <p class="profile-subtitle">Modifica-ti datele personale</p>
            </div>
            
            <form action="updateProfil.jsp" method="post" class="profile-form">
                <div class="form-group">
                    <label for="email"><i class="fas fa-envelope"></i> Email:</label>
                    <div class="input-with-icon">
                        <input type="email" id="email" name="email" value="<%= cont.getEmail() %>" required>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="telefon"><i class="fas fa-phone"></i> Telefon:</label>
                    <div class="input-with-icon">
                        <input type="text" id="telefon" name="telefon" value="<%= cont.getTelefon() %>">
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="nume"><i class="fas fa-user-tag"></i> Nume:</label>
                    <div class="input-with-icon">
                        <input type="text" id="nume" name="nume" value="<%= nume %>" required>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="prenume"><i class="fas fa-user"></i> Prenume:</label>
                    <div class="input-with-icon">
                        <input type="text" id="prenume" name="prenume" value="<%= prenume %>" required>
                    </div>
                </div>
                
                <input type="hidden" name="tipUtilizator" value="<%= (userDetails instanceof Mester) ? "mester" : "client" %>" />
                
                <div class="form-actions">
                    <button type="submit" class="btn-save">
                        <i class="fas fa-save"></i> Salveaza modificarile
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