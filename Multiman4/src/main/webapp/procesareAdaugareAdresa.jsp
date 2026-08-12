<%@ page import="multiman.*, java.util.*" %>
<%
    int idMester = Integer.parseInt(request.getParameter("idMester"));
    String judet = request.getParameter("judet");
    String localitate = request.getParameter("localitate");
    String strada = request.getParameter("strada");
    Cont cont = (Cont) session.getAttribute("cont");

    if (judet == null || localitate == null || strada == null) {
        response.sendRedirect("adaugaAdresa.jsp?mesaj=Toate+câmpurile+sunt+obligatorii");
        return;
    }

    Adresa adresa = new Adresa();
    adresa.setJudet(judet);
    adresa.setLocalitate(localitate);
    adresa.setStrada(strada);

    try {
    	AdreseDatabaseHelper dbHelper = new AdreseDatabaseHelper();
        dbHelper.addAdresaPentruMester(idMester, adresa);
        response.sendRedirect("profil.jsp?username=" + cont.getUsername());
    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("adaugaAdresa.jsp?mesaj=Eroare+la+salvarea+adresei");
    }
%>
