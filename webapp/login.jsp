<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Login - Mana Vault</title>
        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
    </head>
    <body>
        <header><h1>VAULT ACCESS</h1></header>
        <main>
            <form action="${pageContext.request.contextPath}/cards?action=login" method="post">
                <fieldset>
                    <legend>Sign In</legend>
                    <label>Username</label><input type="text" name="username" required>
                    <label>Password</label><input type="password" name="password" required>
                    <input type="submit" value="Login">
                    <p>New collector? <a href="register.jsp" style="color:gold;">Register Account</a></p>
                </fieldset>
            </form>
        </main>
    </body>
</html>
