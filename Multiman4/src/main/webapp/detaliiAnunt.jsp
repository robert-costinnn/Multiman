<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="multiman.*" %>
<%@ page import="java.util.Map" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="header.jspf" %>

<%
    String idAnuntParam = request.getParameter("id");
    if (idAnuntParam == null || idAnuntParam.isEmpty()) {
        response.sendRedirect("vizualizareAnunturi.jsp");
        return;
    }

    int idAnunt;
    try {
        idAnunt = Integer.parseInt(idAnuntParam);
    } catch (NumberFormatException e) {
        response.sendRedirect("vizualizareAnunturi.jsp");
        return;
    }

    AnunturiDatabaseHelper anuntDbHelper = new AnunturiDatabaseHelper();
    Map<String, Object> anunt = anuntDbHelper.getAnuntById(idAnunt);
    
    if (anunt == null || anunt.isEmpty()) {
        response.sendRedirect("vizualizareAnunturi.jsp");
        return;
    }

    // Verificăm dacă utilizatorul curent este proprietarul anunțului
    Integer idMester = (Integer) session.getAttribute("mester.IdMester");
    boolean isOwner = idMester != null && idMester.equals(anunt.get("idMester"));
    Mester mester = (Mester)session.getAttribute("mester");
    request.setAttribute("anunt", anunt);
    request.setAttribute("isOwner", isOwner);
%>

<!DOCTYPE html>
<html lang="ro">
<head>
    <meta charset="UTF-8">
    <title>Multiman: ${fn:escapeXml(anunt.titlu)}</title>
    <link rel="stylesheet" type="text/css" href="CSS/detaliiAnunt.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>

<div class="page-container">
    <div class="anunt-detalii-container">
        <div class="anunt-header">
            <h1 class="anunt-titlu">${fn:escapeXml(anunt.titlu)}</h1>
            <span class="anunt-categorie">${fn:escapeXml(anunt.specializare)}</span>
            
            <c:if test="${mester.idMester == anunt.idMester || sessionScope.tipCont == 'admin'}">
                <div class="anunt-actions">
                    <a href="editareAnunt.jsp?id=${anunt.idAnunt}" class="button-edit">
                        <i class="fas fa-edit"></i> Editeaza
                    </a>
                    <a href="dezactiveazaAnunt.jsp?id=${anunt.idAnunt}" class="button-delete" 
                       onclick="return confirm('Sigur doriți să ștergeți acest anunț?')">
                        <i class="fas fa-trash-alt"></i> Sterge
                    </a>
                </div>
            </c:if>
        </div>
        
        <div class="anunt-body">
            <div class="anunt-info">
                <div class="info-section">
                    <h3><i class="fas fa-info-circle"></i> Informatii generale</h3>                  
	                <div class="info-item" style="font-size: 11px">
	                    <i class="fas fa-calendar-alt"></i>
	                    <span class="info-label">Data postarii:</span>
	                    <span class="info-value">
	                        <fmt:formatDate value="${anunt.dataPostarii}" pattern="dd.MM.yyyy"/>
	                    </span>
	                </div>
	                <div class="info-item" style="font-size: 25px;">
	                    <span class="info-value">
	                        <fmt:formatNumber value="${anunt.pretOra}" type="number" minFractionDigits="2" maxFractionDigits="2"/> RON/ora
	                    </span>
                	</div>
                </div>
               
                
                <div class="info-section">
                    <h3><i class="fas fa-file-alt"></i> Descriere</h3>
                    <p class="anunt-descriere">${fn:escapeXml(anunt.descriere)}</p>
                </div>
            </div>
            
			<div class="anunt-contact">
			    <h3><i class="fas fa-phone-alt"></i> Contact</h3>
				<div class="info-item">
	                <i class="fas fa-user"></i>
	                <span class="info-value">${fn:escapeXml(anunt.mester)}</span>
              	</div>
			    <c:if test="${not empty sessionScope.cont}">
			        <c:set var="numarTelefon" value="${anunt.telefon}" />
			        <c:set var="prefix" value="${fn:substring(numarTelefon, 0, 2)}" />
			        <c:set var="restLungime" value="${fn:length(numarTelefon) - 2}" />
			        <c:set var="mask" value="${fn:substring('******************************', 0, restLungime)}" />
			
			        <div class="contact-info">
			            <div class="info-item">
			                <i class="fas fa-phone"></i>
			                <span id="telefonVal" class="info-value">${prefix}${mask}</span>
			                <button onclick="toggleTelefon()" id="btnTelefon" class="button-show-phone">Afișează numărul</button>
			            </div>
			        </div>
			    </c:if>
			
			    <c:if test="${empty sessionScope.cont}">
	            	<div class="info-item">
	            	   	<i class="fas fa-info-circle"></i>
			        	<p>Trebuie sa fii logat pentru a vedea numarul de telefon.</p>
		            </div>
			    </c:if>
               <div class="info-section">
                    <h3><i class="fas fa-map-marker-alt"></i> Locatie</h3>
                    <div class="info-item">
                        <i class="fas fa-home"></i>
                        <span class="info-value">${fn:escapeXml(anunt.adresaCompleta)}</span>
                    </div>
                </div>
			</div>


        </div>
    </div>
</div>
<%@ include file="footer.jspf" %>
<script>
    let telefonVizibil = false;

    function toggleTelefon() {
        const span = document.getElementById("telefonVal");
        const btn = document.getElementById("btnTelefon");
        const numarComplet = "${fn:escapeXml(anunt.telefon)}";

        if (!span || !btn) return;

        if (telefonVizibil) {
            const prefix = numarComplet.substring(0, 2);
            const rest = numarComplet.length - 2;
            const mask = "*".repeat(rest);
            span.textContent = prefix + mask;
            btn.textContent = "Afișează numărul";
        } else {
            span.textContent = numarComplet;
            btn.textContent = "Ascunde numărul";
        }

        telefonVizibil = !telefonVizibil;
    }
</script>


</body>
</html>