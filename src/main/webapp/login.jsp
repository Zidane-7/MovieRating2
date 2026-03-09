<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Movie Rating System - Login</title>
    
</head>
<body>
    <div class="login-container">
        <h2>Movie Rating System</h2>
        <form action="login" method="post">
            <input type="text" name="username" placeholder="Username" required><br>
            <input type="password" name="password" placeholder="Password" required>
            <input type="submit" value="Login">
        </form>
        <% if (request.getParameter("error") != null) { %>
            <p class="error">Invalid username or password!</p>
        <% } %>
        <div class="info">
            <p>Users: user1-user10<br>Passwords: pass1-pass10</p>
        </div>
    </div>
</body>
</html>
