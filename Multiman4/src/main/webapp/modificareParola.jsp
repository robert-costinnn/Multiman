<%@ page import="multiman.ContDatabaseHelper, multiman.Cont" %>
<%
    String email = request.getParameter("email");
    String parolaNoua = request.getParameter("parolaNoua");

    ContDatabaseHelper contDB = new ContDatabaseHelper();
    Cont cont = new Cont();
    cont.setEmail(email);
    cont.setParola(parolaNoua);

    try {
        if (contDB.verificareEmail(email)) {
            if (contDB.actualizareParola(cont)) {
                session.setAttribute("resetSuccess", "Parola a fost resetata cu succes!");
                response.sendRedirect("login.jsp");
            } else {
                session.setAttribute("resetError", "Eroare la resetarea parolei.");
                response.sendRedirect("resetareParola.jsp");
            }
        } else {
            session.setAttribute("resetError", "Email-ul nu exista in baza de date.");
            response.sendRedirect("resetareParola.jsp");
        }
    } catch (Exception e) {
        session.setAttribute("resetError", "Eroare: " + e.getMessage());
        response.sendRedirect("resetareParola.jsp");
    }
%>
