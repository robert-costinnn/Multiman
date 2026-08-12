<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="multiman.*" %>
<%@ page import="java.util.*" %>

<%
    Enumeration<String> params = request.getParameterNames();
    while(params.hasMoreElements()) {
        String paramName = params.nextElement();
        System.out.println(paramName + ": " + request.getParameter(paramName));
    }

    // 1. Verify session
    Object mesterObj = session.getAttribute("mester");
    String tipCont = (String) session.getAttribute("tipCont");

    if (mesterObj == null && (tipCont == null || !tipCont.equals("admin"))) {
        session.setAttribute("errorMessage", "Trebuie să fii autentificat pentru a edita anunțuri.");
        response.sendRedirect("login.jsp");
        return;
    }

    int idMester = -1;
    if (mesterObj != null) {
        Mester mester = (Mester) mesterObj;
        idMester = mester.getIdMester();
    }

    // 2. Get and validate parameters
    String idAnuntParam = request.getParameter("idAnunt");
    String titlu = request.getParameter("titlu");
    String descriere = request.getParameter("descriere");
    String pretOraParam = request.getParameter("pretOra");

    if (idAnuntParam == null || titlu == null || descriere == null || pretOraParam == null) {
        session.setAttribute("errorMessage", "Toate câmpurile sunt obligatorii.");
        response.sendRedirect("editareAnunt.jsp?id=" + (idAnuntParam != null ? idAnuntParam : ""));
        return;
    }

    // 3. Parse parameters
    int idAnunt;
    double pretOra;
    try {
        idAnunt = Integer.parseInt(idAnuntParam);
        pretOra = Double.parseDouble(pretOraParam);
        
        if (pretOra < 0) {
            throw new NumberFormatException();
        }
    } catch (NumberFormatException e) {
        session.setAttribute("errorMessage", "Date invalide introduse.");
        response.sendRedirect("editareAnunt.jsp?id=" + idAnuntParam);
        return;
    }

    // 4. Verify announcement ownership or admin rights
    AnunturiDatabaseHelper anuntHelper = new AnunturiDatabaseHelper();
    Map<String, Object> anunt = anuntHelper.getAnuntById(idAnunt);
    
    if (anunt == null) {
        session.setAttribute("errorMessage", "Anunțul nu există.");
        response.sendRedirect("vizualizareAnunturi.jsp");
        return;
    }

    // Permitem editarea dacă:
    // - utilizatorul este admin
    // - SAU meșterul este proprietarul anunțului
    if (!"admin".equals(tipCont)) {
        Object idMesterAnunt = anunt.get("idMester");
        if (idMesterAnunt == null || !idMesterAnunt.equals(idMester)) {
            session.setAttribute("errorMessage", "Nu ai permisiunea de a edita acest anunț.");
            response.sendRedirect("vizualizareAnunturi.jsp");
            return;
        }
    }

    // 5. Actualizare anunț
    boolean success = anuntHelper.actualizeazaAnunt(idAnunt, titlu, descriere, pretOra);
    
    if (success) {
        session.setAttribute("successMessage", "Anunțul a fost actualizat cu succes!");
        response.sendRedirect("detaliiAnunt.jsp?id=" + idAnunt);
    } else {
        session.setAttribute("errorMessage", "A apărut o eroare la actualizarea anunțului.");
        response.sendRedirect("editareAnunt.jsp?id=" + idAnuntParam);
    }
%>
