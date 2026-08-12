<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="multiman.*" %>

<%
    String tipCont = (String) session.getAttribute("tipCont");
    if (tipCont == null || !"admin".equals(tipCont)) {
        session.setAttribute("errorMessage", "Acces interzis.");
        response.sendRedirect("index.jsp");
        return;
    }

    String nume = request.getParameter("numeSpecializare");

    if (nume != null && !nume.trim().isEmpty()) {
        SpecializareDatabaseHelper helper = new SpecializareDatabaseHelper();
        boolean succes = helper.adaugaSpecializare(nume.trim());

        if (succes) {
            session.setAttribute("successMessage", "Specializarea a fost adăugată cu succes.");
        } else {
            session.setAttribute("errorMessage", "Eroare la adăugarea specializării. Posibil să existe deja.");
        }
    } else {
        session.setAttribute("errorMessage", "Numele specializării nu poate fi gol.");
    }

    response.sendRedirect("adminDashboard.jsp");
%>
