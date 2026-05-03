<%-- 
    This file displays the specific details for an individual card.
    @author Brandon
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>${card.name} - Details</title>
        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
    </head>
    <body>
        <header>
            <h1>CARD DETAILS</h1>
            <nav><a href="${pageContext.request.contextPath}/cards">← Back to Collection</a></nav>
        </header>

        <main>
            <div class="details-flex">
                <%-- Large Art Display --%>
                <img src="${card.imageUrl}" alt="${card.name}" class="detail-img">

                <%-- Information Panel --%>
                <div class="info-panel">
                    <h2>${card.name}</h2>
                    <table>
                        <tr><th>Attribute</th><th>Information</th></tr>
                        <tr><td>Type</td><td>${card.type}</td></tr>
                        <tr><td>Set</td><td>${card.setName}</td></tr>
                        <tr><td>Artist</td><td>${card.artist}</td></tr>
                        <tr><td>Condition</td><td>${card.condition}</td></tr>
                        <tr><td>Market Value</td><td class="price">$${card.value}</td></tr>
                    </table>

                    <%-- Functional Buttons --%>
                    <div class="admin-actions">
                        <a href="${pageContext.request.contextPath}/cards?action=delete&id=${card.id}" 
                           class="delete-btn" 
                           onclick="return confirm('Are you sure you want to remove this card?');">
                            REMOVE FROM VAULT
                        </a>
                    </div>
                </div>
            </div>
        </main>

        <footer>This site is for educational purposes only.</footer>
    </body>
</html>
