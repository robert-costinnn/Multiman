<%@ page import="java.sql.*" %>
<%@ page import="multiman.ContDatabaseHelper" %>
<%@ page import="multiman.DataBaseHelper" %>
<%@ page session="true" %>

<%
    String nume = request.getParameter("nume");
    String prenume = request.getParameter("prenume");
    String username = request.getParameter("username");
    String email = request.getParameter("email");
    String parola = request.getParameter("parola");
    String confirmaParola = request.getParameter("confirma-parola");
    String telefon = request.getParameter("telefon");
    String tipCont = request.getParameter("tipCont");

    // Creăm instanța pentru helper
    ContDatabaseHelper dbHelper = new ContDatabaseHelper();

    // Validare câmpuri (fără parolă)
    if (!dbHelper.isInputValid(nume) || !dbHelper.isInputValid(prenume) ||
        !dbHelper.isInputValid(username) || !dbHelper.isInputValid(email) ||
        !dbHelper.isInputValid(telefon) || !dbHelper.isInputValid(tipCont)) {

        session.setAttribute("errorMessage", "Datele introduse conțin caractere interzise (<, >, \", ').");
        response.sendRedirect("creareCont.jsp");
        return;
    }

    // Verificare parolă
    if (!parola.equals(confirmaParola)) {
        session.setAttribute("errorMessage", "Parolele nu coincid.");
        response.sendRedirect("creareCont.jsp");
        return;
    }

    try {
        // Criptăm parola
        String parolaHashed = dbHelper.hashPassword(parola);

        if (dbHelper.verificareUser(username)) {
            session.setAttribute("errorMessage", "Username-ul este deja folosit.");
            response.sendRedirect("creareCont.jsp");
        } else if (dbHelper.verificareEmail(email)) {
            session.setAttribute("errorMessage", "Email-ul este deja folosit.");
            response.sendRedirect("creareCont.jsp");
        } else {
            boolean success = dbHelper.creareCont(username, email, parolaHashed, telefon, nume, prenume, tipCont);
            if (success) {
                session.setAttribute("showWelcome", "true");
                session.setAttribute("username", username);
                response.sendRedirect("index.jsp");
            } else {
                session.setAttribute("errorMessage", "A apărut o eroare la crearea contului.");
                response.sendRedirect("creareCont.jsp");
            }
        }
    } catch (SQLException e) {
        session.setAttribute("errorMessage", "Eroare la conectarea la baza de date.");
        response.sendRedirect("creareCont.jsp");
        e.printStackTrace();
    } catch (Exception e) {
        session.setAttribute("errorMessage", "Eroare internă la criptarea parolei.");
        response.sendRedirect("creareCont.jsp");
        e.printStackTrace();
    }
%>
