<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="multiman.*" %>
<%@ page import="javax.servlet.http.*, java.util.*" %>

<%
    // Verificare sesiune
    Cont contSession = (Cont) session.getAttribute("cont");
    if (contSession == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Preluăm parametrii din formular
    String email = request.getParameter("email");
    String telefon = request.getParameter("telefon");
    String nume = request.getParameter("nume");
    String prenume = request.getParameter("prenume");
    String tipUtilizator = request.getParameter("tipUtilizator");

    if (email == null || telefon == null || nume == null || prenume == null || tipUtilizator == null) {
        response.sendRedirect("error.jsp?message=Parametri+incompleti");
        return;
    }

    try {
        ContDatabaseHelper dbHelper = new ContDatabaseHelper();

        // Refacem contul din baza de date după ID
        Cont cont = dbHelper.getContByUsername(contSession.getUsername());
        if (cont == null) {
            response.sendRedirect("error.jsp?message=Cont+inexistent");
            return;
        }

        cont.setEmail(email);
        cont.setTelefon(telefon);
        dbHelper.updateCont(cont);

        if (tipUtilizator.equals("mester")) {
            Mester mester = (Mester) dbHelper.getUserDetails(cont.getIdCont());
            mester.setNume(nume);
            mester.setPrenume(prenume);
            dbHelper.updateUserDetails(mester);

        } else if (tipUtilizator.equals("client")) {
            Client client = (Client) dbHelper.getUserDetails(cont.getIdCont());
            client.setNume(nume);
            client.setPrenume(prenume);
            dbHelper.updateUserDetails(client);

        } else {
            response.sendRedirect("error.jsp?message=Tip+utilizator+necunoscut");
            return;
        }

        // Redirectare după succes
        response.sendRedirect("profil.jsp?username=" + cont.getUsername());

    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("error.jsp?message=Eroare+la+actualizarea+profilului!+" + e.getMessage());
    }
%>
