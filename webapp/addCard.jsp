<%-- 
    This file provides the interface for adding new high-value cards.
    @author Brandon
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Add Card - Mana Vault</title>
        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
    </head>
    <body>
        <header>
            <h1>ADD TO VAULT</h1>
            <nav><a href="${pageContext.request.contextPath}/cards">← Back to Collection</a></nav>
        </header>
        <main>
            <form action="${pageContext.request.contextPath}/cards" method="post">
                <fieldset>
                    <legend>Card Entry</legend>
                    <label>Card Name</label><input type="text" name="name" required>
                    <label>Set Name</label><input type="text" name="setName" required>
                    <label>Type</label><input type="text" name="type">
                    <label>Artist Name</label><input type="text" name="artist">
                    <label>Market Value ($)</label><input type="text" name="value">
                    <label>Image URL</label><input type="text" name="imageUrl">
                    <input type="hidden" name="condition" value="Near Mint">
                    <input type="submit" value="Register Card">
                </fieldset>
            </form>
        </main>
        <footer>This site is for educational purposes only.</footer>
    </body>
</html>
