<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="multiman.Mester" %>
<%@ page import="multiman.Anunt" %>
<%@ page import="multiman.AnunturiDatabaseHelper" %>

<%
    // Ia obiectul Mester din sesiune
    Object mesterObj = session.getAttribute("mester");
    if (mesterObj == null || !(mesterObj instanceof Mester)) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    Mester mester = (Mester) mesterObj;
    int idMester = mester.getIdMester();

    // Preia parametrii din formular
    String titlu = request.getParameter("titlu");
    String descriere = request.getParameter("descriere");
    String pretStr = request.getParameter("pret");
    String idAdresaStr = request.getParameter("idAdresa");
    String idCategorieStr = request.getParameter("idCategorie");

    // Verifică dacă sunt valabile
    if (titlu == null || titlu.isEmpty() ||
        pretStr == null || pretStr.isEmpty() ||
        idAdresaStr == null || idAdresaStr.isEmpty() ||
        idCategorieStr == null || idCategorieStr.isEmpty()) {

        session.setAttribute("errorMessage", "Completează toate câmpurile obligatorii!");
        response.sendRedirect("adaugaAnunt.jsp");
        return;
    }

    try {
        float pret = Float.parseFloat(pretStr);
        int idAdresa = Integer.parseInt(idAdresaStr);
        int idCategorie = Integer.parseInt(idCategorieStr);

        Anunt anunt = new Anunt(idMester, titlu, descriere, pret, idAdresa, idCategorie);
        AnunturiDatabaseHelper helper = new AnunturiDatabaseHelper();

        if (helper.adaugaAnunt(anunt)) {
            session.setAttribute("successMessage", "Anunțul a fost adăugat cu succes!");
            response.sendRedirect("vizualizareAnunturi.jsp");
        } else {
            session.setAttribute("errorMessage", "Eroare la adăugarea anunțului!");
            response.sendRedirect("adaugaAnunt.jsp");
        }
    } catch (NumberFormatException e) {
        session.setAttribute("errorMessage", "Valori numerice invalide!");
        response.sendRedirect("adaugaAnunt.jsp");
    } catch (Exception e) {
        session.setAttribute("errorMessage", "Eroare server: " + e.getMessage());
        response.sendRedirect("adaugaAnunt.jsp");
    }
%>
