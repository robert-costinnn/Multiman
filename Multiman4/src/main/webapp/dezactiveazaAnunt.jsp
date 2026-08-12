<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="multiman.*" %>
<%@ page import="java.util.Map" %>
<%@ include file="header.jspf" %>

<%
    // 1. Verificare sesiune și tip cont
    Object mesterObj = session.getAttribute("mester");
    String tipCont = (String) session.getAttribute("tipCont");

    if (mesterObj == null && (tipCont == null || !tipCont.equals("admin"))) {
        session.setAttribute("errorMessage", "Trebuie să fii autentificat pentru a gestiona anunțuri.");
        response.sendRedirect("login.jsp");
        return;
    }

    int idMester = -1;
    if (mesterObj != null) {
        Mester mester = (Mester) mesterObj;
        idMester = mester.getIdMester();
    }

    // 2. Preluare ID anunț
    String idAnuntParam = request.getParameter("id");
    if (idAnuntParam == null || idAnuntParam.isEmpty()) {
        session.setAttribute("errorMessage", "Anunț invalid.");
        response.sendRedirect("vizualizareAnunturi.jsp");
        return;
    }

    int idAnunt;
    try {
        idAnunt = Integer.parseInt(idAnuntParam);
    } catch (NumberFormatException e) {
        session.setAttribute("errorMessage", "ID anunț invalid.");
        response.sendRedirect("vizualizareAnunturi.jsp");
        return;
    }

    // 3. Verificare drepturi asupra anunțului sau admin
    AnunturiDatabaseHelper anuntHelper = new AnunturiDatabaseHelper();
    Map<String, Object> anunt = anuntHelper.getAnuntById(idAnunt);
    
    if (anunt == null) {
        session.setAttribute("errorMessage", "Anunțul nu există.");
        response.sendRedirect("vizualizareAnunturi.jsp");
        return;
    }

    if (!"admin".equals(tipCont)) {
        Object idMesterAnunt = anunt.get("idMester");
        if (idMesterAnunt == null || !idMesterAnunt.equals(idMester)) {
            session.setAttribute("errorMessage", "Nu ai permisiunea de a gestiona acest anunț.");
            response.sendRedirect("vizualizareAnunturi.jsp");
            return;
        }
    }

    // 4. Marcare anunț ca indisponibil
    boolean success = anuntHelper.updateStatusAnunt(idAnunt, "inactiv");
    
    if (success) {
        System.out.println("Succes!");
        session.setAttribute("successMessage", "Anunțul a fost marcat ca indisponibil cu succes!");
    } else {
        session.setAttribute("errorMessage", "A apărut o eroare la actualizarea anunțului.");
    }

    response.sendRedirect("detaliiAnunt.jsp?id=" + idAnunt);
%>
