<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Register - Mana Vault</title>
        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
    </head>
    <body>
        <header><h1>CREATE ACCOUNT</h1></header>
        <main>
            <%-- This calls the doPost in CardServlet with the 'register' action --%>
            <form action="${pageContext.request.contextPath}/cards?action=register" method="post">
                <fieldset>
                    <legend>New Collector Registration</legend>
                    <label>Choose Username</label>
                    <input type="text" name="username" required>

                    <label>Choose Password</label>
                    <input type="password" name="password" required>

                    <input type="submit" value="Create Account">
                    <p>Already have an account? <a href="login.jsp" style="color:gold;">Sign In</a></p>
                </fieldset>
            </form>
        </main>
        <footer>This site is for educational purposes only.</footer>
    </body>
</html>
