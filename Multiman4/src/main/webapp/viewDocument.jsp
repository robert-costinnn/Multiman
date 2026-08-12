<%@ page contentType="application/pdf" %>
<%@ page import="multiman.*" %>
<%@ page import="java.io.*" %>
<%
/*    String idMesterParam = request.getParameter("idMester");
    String idSpecializareParam = request.getParameter("idSpecializare");
    
    if (idMesterParam == null || idSpecializareParam == null) {
        response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Parametri lipsă");
        return;
    }
    
    try {
        int idMester = Integer.parseInt(idMesterParam);
        int idSpecializare = Integer.parseInt(idSpecializareParam);
        
        SpecializareDatabaseHelper helper = new SpecializareDatabaseHelper();
        byte[] documentContent = helper.getDocumentContent(idMester, idSpecializare);
        
        if (documentContent == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Documentul nu a fost găsit");
            return;
        }
        
        // Setează headere pentru afișare în browser
        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "inline; filename=document.pdf");
        response.setContentLength(documentContent.length);
        
        // Scrie conținutul PDF în răspuns
        ServletOutputStream outStream = response.getOutputStream();
        outStream.write(documentContent);
        outStream.flush();
    } catch (Exception e) {
        response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Eroare la afișarea documentului");
    }*/
%>