<%@ page import="multiman.SpecializareDatabaseHelper" %>
<%@ page import="java.io.*" %>

<%
    int idMester = Integer.parseInt(request.getParameter("idMester"));
    int idSpecializare = Integer.parseInt(request.getParameter("idSpecializare"));

    SpecializareDatabaseHelper helper = new SpecializareDatabaseHelper();
    String documentPath = null;

    try {
        documentPath = helper.getDocumentPath(idMester, idSpecializare);

        if (documentPath == null || documentPath.isEmpty()) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Documentul nu a fost găsit.");
            return;
        }

        File file = new File(documentPath);

        if (!file.exists() || !file.isFile()) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Documentul nu există pe server.");
            return;
        }

        response.setContentType("application/octet-stream");
        response.setHeader("Content-Disposition", "attachment; filename=\"" + file.getName() + "\"");
        response.setContentLengthLong(file.length());

        try (BufferedInputStream in = new BufferedInputStream(new FileInputStream(file));
             BufferedOutputStream bout = new BufferedOutputStream(response.getOutputStream())) {

            byte[] buffer = new byte[8192];
            int bytesRead;

            while ((bytesRead = in.read(buffer)) != -1) {
                bout.write(buffer, 0, bytesRead);
            }
        }

    } catch (Exception e) {
        e.printStackTrace();
        response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Eroare la accesarea documentului.");
    }
%>
