<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ include file="header.jspf" %>

<!DOCTYPE html>
<html lang="ro">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Multiman: Home</title>
    <link rel="stylesheet" href="CSS/index.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>
    <!-- Hero Section -->
    <section class="hero-section">
        <div class="hero-content">
            <h1 class="hero-title">
                Bine ai venit pe <span style="color: #3a5a40;">Multiman</span>
                <c:if test="${not empty sessionScope.cont}">
                    , <span style="color: white;">${fn:escapeXml(sessionScope.cont.username)}</span>!
                </c:if>
            </h1>
            <p class="hero-subtitle">Gaseste cei mai buni mesteri pentru nevoile tale</p>
            
            <div class="container-btn">
                <div class="btn-container">
                    <a href="vizualizareAnunturi.jsp" class="btn btn-primary">
                        <i class="fas fa-tools"></i> Vezi anunțuri
                    </a>
                    <c:choose>
                        <c:when test="${empty sessionScope.cont}">
                            <a href="login.jsp" class="btn btn-secondary">
                                <i class="fas fa-sign-in-alt"></i> Autentificare
                            </a>
                        </c:when>
                        <c:otherwise>
                            <c:if test="${sessionScope.tipCont == 'mester'}">
                                <a href="adaugaAnunt.jsp" class="btn btn-secondary">
                                    <i class="fas fa-plus-circle"></i> Adaugă anunț
                                </a>
                            </c:if>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </section>

    <!-- Categories Section -->
    <section class="categories-section">
        <h2 class="section-title">Categorii populare</h2>
        <p>Gaseste specialisti in orice domeniu</p>
        
        <div class="category-buttons">
            <a href="vizualizareAnunturi.jsp?specializare=Instalator&judet=" class="category-btn">Instalatori</a>
            <a href="vizualizareAnunturi.jsp?specializare=Electrician&judet=" class="category-btn">Electricieni</a>
            <a href="vizualizareAnunturi.jsp?specializare=Zidar&judet=" class="category-btn">Zidari</a>
            <a href="vizualizareAnunturi.jsp?specializare=Tamplar&judet=" class="category-btn">Tamplari</a>
            <a href="vizualizareAnunturi.jsp?specializare=Parchetar&judet=" class="category-btn">Parchetari</a>
        </div>
    </section>

	<section class="features-section">
	    <h2 class="section-title" style="color: #3a5a40;">De ce sa alegi Multiman?</h2>
	    <div class="features-grid">
	        <div class="feature-card">
	            <div class="feature-icon">
	                <i class="fas fa-clock"></i>
	            </div>
	            <h3 class="feature-title">Rapid</h3>
	            <p>Gaseste mesteri disponibili in maxim 24 de ore</p>
	        </div>
	        
	        <div class="feature-card">
	            <div class="feature-icon">
	                <i class="fas fa-medal"></i>
	            </div>
	            <h3 class="feature-title">Profesionisti</h3>
	            <p>Mesteri verificati si evaluati de comunitate</p>
	        </div>
	        
	        <div class="feature-card">
	            <div class="feature-icon">
	                <i class="fas fa-euro-sign"></i>
	            </div>
	            <h3 class="feature-title">Preturi corecte</h3>
	            <p>Transparenta totala în preturi</p>
	        </div>
	    </div>
	</section>

    <%@ include file="footer.jspf" %>
</body>
</html>
