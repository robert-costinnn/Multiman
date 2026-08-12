<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<%@ page import="multiman.*" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ include file="header.jspf" %>

<%
    AnunturiDatabaseHelper anunturiDbHelper = new AnunturiDatabaseHelper();
    AdreseDatabaseHelper adreseDbHelper = new AdreseDatabaseHelper();
    SpecializareDatabaseHelper specializareHelper = new SpecializareDatabaseHelper();   
    
    String specializareSelectata = request.getParameter("specializare");
    String judetSelectat = request.getParameter("judet");
    String localitateSelectata = request.getParameter("localitate");
    String sortBy = request.getParameter("sortBy");
    
    List<String> specializari = specializareHelper.getNumeSpecializare(); 
    List<String> judete = adreseDbHelper.getDistinctJudete();
    List<String> localitati = (judetSelectat != null && !judetSelectat.isEmpty()) 
        ? adreseDbHelper.getLocalitatiByJudet(judetSelectat) 
        : new ArrayList<>();
    
    List<Map<String, String>> anunturi = anunturiDbHelper.getAnunturiFiltrate(
            specializareSelectata, judetSelectat, localitateSelectata, sortBy
    );
    
    // --- PAGINARE ---
    int anunturiPePagina = 6; // nr anunturi per pagina
    int paginaCurenta = 1;
    String paramPagina = request.getParameter("pagina");
    if (paramPagina != null) {
        try {
            paginaCurenta = Integer.parseInt(paramPagina);
            if (paginaCurenta < 1) paginaCurenta = 1;
        } catch (NumberFormatException e) {
            paginaCurenta = 1;
        }
    }
    int totalAnunturi = anunturi.size();
    int totalPagini = (int) Math.ceil((double) totalAnunturi / anunturiPePagina);
    
    int startIndex = (paginaCurenta - 1) * anunturiPePagina;
    int endIndex = Math.min(startIndex + anunturiPePagina, totalAnunturi);
    
    List<Map<String, String>> anunturiPagina = new ArrayList<>();
    if (!anunturi.isEmpty() && startIndex < totalAnunturi) {
        anunturiPagina = anunturi.subList(startIndex, endIndex);
    }
    // --- sfârșit paginare ---
    
    request.setAttribute("specializari", specializari);
    request.setAttribute("judete", judete);
    request.setAttribute("localitati", localitati);
    request.setAttribute("anunturiPagina", anunturiPagina);
    request.setAttribute("specializareSelectata", specializareSelectata);
    request.setAttribute("judetSelectat", judetSelectat);
    request.setAttribute("localitateSelectata", localitateSelectata);
    request.setAttribute("paginaCurenta", paginaCurenta);
    request.setAttribute("totalPagini", totalPagini);
    request.setAttribute("sortBy", sortBy);
    
    if(session.getAttribute("mester") != null){
		    Mester mester = (Mester)session.getAttribute("mester");
		    Integer idMester = mester.getIdMester();
		    request.setAttribute("isMesterAutentificat", idMester != null && idMester > 0);
 		}
%>

<!DOCTYPE html>
<html lang="ro">
<head>
    <meta charset="UTF-8">
    <title>Multiman: Anunturi</title>
    <link rel="stylesheet" type="text/css" href="CSS/anunturi.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <script src="js/filtrareAnunturi.js"></script>
</head>
<body>
<div class="page-container">
    <div class="sidebar">
        <c:if test="${isMesterAutentificat}">
            <div class="adauga-anunt-container">
                <a href="adaugaAnunt.jsp" class="button-adauga">
                    <i class="fas fa-plus-circle"></i> Adauga un anunt nou
                </a>
            </div>
        </c:if>
        
        <h3><i class="fas fa-filter"></i> Filtre</h3>
        <form id="filterForm" method="get" class="filtre-form">
            <div class="filtru">
                <label for="specializare"><i class="fas fa-tags"></i> Specializare:</label>
                <select id="specializare" name="specializare" onchange="submitFilters()">
                    <option value="">Toate specializările</option>
                    <c:forEach items="${specializari}" var="specializare">
                        <option value="${specializare}" ${specializare eq specializareSelectata ? 'selected' : ''}>${specializare}</option>
                    </c:forEach>
                </select>
            </div>
            
            <div class="filtru">
                <label for="judet"><i class="fas fa-map-marked-alt"></i> Judet:</label>
                <select id="judet" name="judet" onchange="updateLocalitati()">
                    <option value="">Toate judetele</option>
                    <c:forEach items="${judete}" var="judet">
                        <option value="${judet}" ${judet eq judetSelectat ? 'selected' : ''}>${judet}</option>
                    </c:forEach>
                </select>
            </div>
            
            <div class="filtru">
                <label for="localitate"><i class="fas fa-map-marker-alt"></i> Localitate:</label>
                <select id="localitate" name="localitate" onchange="submitFilters()" ${empty localitati ? 'disabled' : ''}>
                    <option value="">Toate localitatile</option>
                    <c:forEach items="${localitati}" var="localitate">
                        <option value="${localitate}" ${localitate eq localitateSelectata ? 'selected' : ''}>${localitate}</option>
                    </c:forEach>
                </select>
            </div>
            
            <button type="button" id="resetFilters" class="reset-button">
                <i class="fas fa-broom"></i> Reseteaza filtrele
            </button>
        </form>
    </div>

    <div class="main-content">
        <div class="sorting-controls">
            <label for="sortBy">Sortează după:</label>
            <select id="sortBy" name="sortBy" onchange="sortAnunturi()">
                <option value="data_desc" ${sortBy == 'data_desc' ? 'selected' : ''}>Data postării (Cele mai noi)</option>
                <option value="data_asc" ${sortBy == 'data_asc' ? 'selected' : ''}>Data postării (Cele mai vechi)</option>
                <option value="pret_asc" ${sortBy == 'pret_asc' ? 'selected' : ''}>Preț (Crescător)</option>
                <option value="pret_desc" ${sortBy == 'pret_desc' ? 'selected' : ''}>Preț (Descrescător)</option>
            </select>
        </div>

        <c:choose>
            <c:when test="${not empty anunturiPagina}">
                <div class="anunturi-grid">
                    <c:forEach items="${anunturiPagina}" var="anunt">
                        <div class="anunt-card">
                            <div class="anunt-header">
                                <h3 class="anunt-titlu">${fn:escapeXml(anunt.titlu)}</h3>
                                <span class="anunt-categorie">${fn:escapeXml(anunt.specializare)}</span>
                            </div>
                            
                            <div class="anunt-body">
                                <div class="anunt-info">
                                    <span class="info-item">
                                        <i class="fas fa-user"></i> ${fn:escapeXml(anunt.mester)}
                                    </span>
                                    <span class="info-item">
                                        <i class="fas fa-money-bill-wave"></i> ${fn:escapeXml(anunt.pret_ora)} RON/ora
                                    </span>
                                </div>
                                <div class="anunt-location">
                                    <i class="fas fa-map-marker-alt"></i> ${fn:escapeXml(anunt.adresa)}
                                </div>
                            </div>
                            
                            <div class="anunt-footer">
                                <span class="anunt-data">
                                    <i class="fas fa-calendar-alt"></i> ${fn:escapeXml(anunt.dataPostarii)}
                                </span>
                                <a href="detaliiAnunt.jsp?id=${anunt.idAnunt}" class="button-detalii">
                                    <i class="fas fa-info-circle"></i> Detalii
                                </a>
                            </div>
                        </div>
                    </c:forEach>
                </div>
                
                <!-- Pagination controls -->
                <div class="pagination">
				    <c:if test="${totalPagini > 1}">
				        <!-- Buton Prima pagina -->
				        <c:if test="${paginaCurenta > 1}">
				            <a href="?pagina=1&specializare=${specializareSelectata}&judet=${judetSelectat}&localitate=${localitateSelectata}&sortBy=${sortBy}" class="page-link" title="Prima pagină">
				                <i class="fas fa-angle-double-left"></i>
				            </a>
				        </c:if>
				        
				        <!-- Buton Anterior -->
				        <c:if test="${paginaCurenta > 1}">
				            <a href="?pagina=${paginaCurenta - 1}&specializare=${specializareSelectata}&judet=${judetSelectat}&localitate=${localitateSelectata}&sortBy=${sortBy}" class="page-link" title="Pagina anterioară">
				                <i class="fas fa-angle-left"></i>
				            </a>
				        </c:if>
				
				        <!-- Numere pagini -->
				        <c:forEach var="i" begin="1" end="${totalPagini}">
				            <c:choose>
				                <c:when test="${i == paginaCurenta}">
				                    <span class="page-link current">${i}</span>
				                </c:when>
				                <c:otherwise>
				                    <a href="?pagina=${i}&specializare=${specializareSelectata}&judet=${judetSelectat}&localitate=${localitateSelectata}&sortBy=${sortBy}" class="page-link">${i}</a>
				                </c:otherwise>
				            </c:choose>
				        </c:forEach>
				
				        <!-- Buton Următor -->
				        <c:if test="${paginaCurenta < totalPagini}">
				            <a href="?pagina=${paginaCurenta + 1}&specializare=${specializareSelectata}&judet=${judetSelectat}&localitate=${localitateSelectata}&sortBy=${sortBy}" class="page-link" title="Pagina următoare">
				                <i class="fas fa-angle-right"></i>
				            </a>
				        </c:if>
				
				        <!-- Buton Ultima pagina -->
				        <c:if test="${paginaCurenta < totalPagini}">
				            <a href="?pagina=${totalPagini}&specializare=${specializareSelectata}&judet=${judetSelectat}&localitate=${localitateSelectata}&sortBy=${sortBy}" class="page-link" title="Ultima pagină">
				                <i class="fas fa-angle-double-right"></i>
				            </a>
				        </c:if>
				    </c:if>
				</div>

                
            </c:when>
            <c:otherwise>
                <div class="niciun-rezultat">
                    <i class="fas fa-info-circle"></i>
                    <p>Nu exista anunturi care sa corespunda filtrelor selectate.</p>
                    <a href="vizualizareAnunturi.jsp" class="button-reseteaza">Reseteaza filtrele</a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>
 <%@ include file="footer.jspf" %>
</body>
</html>
