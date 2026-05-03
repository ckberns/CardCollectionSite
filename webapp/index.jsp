<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Mana Vault Catalog</title>
        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
    </head>
    <body>
        <header>
            <h1>MANA VAULT</h1>
            <nav>
                <a href="${pageContext.request.contextPath}/cards">View Collection</a>
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <a href="${pageContext.request.contextPath}/addCard.jsp">Add New Card</a>
                        <a href="${pageContext.request.contextPath}/cards?action=logout">Logout (${sessionScope.user})</a>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/login.jsp">Login</a>
                    </c:otherwise>
                </c:choose>
            </nav>
        </header>

        <main>
            <%-- Site Introduction Section --%>
            <article>
                <h2>Welcome to the Vault</h2>
                <p>
                    The <span>Mana Vault</span> is a digital catalog designed to store and showcase 
                    desirable Magic: The Gathering cards. This platform serves as a bridge for 
                    <em>local card shops</em> looking to establish an online presence and for collectors 
                    organizing their most prized assets.
                </p>
                <p>
                    Rather than tracking bulk inventory, we focus on the high-value cards that define a collection. 
                    Browse the gallery below to view card art, check current market values, and filter by set.
                </p>
                
                <%-- Conditional Call to Action --%>
                <c:if test="${empty sessionScope.user}">
                    <aside>
                        Want to manage your own inventory? 
                        <a href="${pageContext.request.contextPath}/login.jsp" style="color: Gold; font-weight: bold;">Sign in</a> 
                        to start adding cards to the vault.
                    </aside>
                </c:if>
            </article>

            <%-- Search/Filter Section --%>
            <form action="${pageContext.request.contextPath}/cards" method="get">
                <fieldset>
                    <legend>Search Vault</legend>
                    <input type="text" name="query" placeholder="Search by name or set...">
                    <input type="submit" value="Search">
                </fieldset>
            </form>

            <%-- Card Grid --%>
            <div class="gallery">
                <c:forEach var="card" items="${cardList}">
                    <article class="card-box">
                        <a href="${pageContext.request.contextPath}/cards?action=details&id=${card.id}">
                            <img src="${card.imageUrl}" alt="${card.name}">
                        </a>
                        <h3>${card.name}</h3>
                        <p><span class="gold-label">Set:</span> ${card.setName}</p>
                    </article>
                </c:forEach>
            </div>
        </main>

        <footer>This site is for educational purposes only.</footer>
    </body>
</html>
