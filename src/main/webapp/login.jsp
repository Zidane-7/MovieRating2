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
        <% 
            String error = request.getParameter("error");
            String success = request.getParameter("success");
            
            if (error != null) { 
        %>
            <p class="error">Invalid username or password!</p>
        <% } else if ("created".equals(success)) { %>
            <p style="color: green;">User created successfully! Please login.</p>
        <% } else if ("deleted".equals(success)) { %>
            <p style="color: green;">User deleted successfully!</p>
        <% } %>
        
        <div class="info">
            <p>Users: user1-user10<br>Passwords: pass1-pass10</p>
        </div>
        
        <br>
        <a href="createUser.jsp">Create New User</a>
    </div>
</body>
</html>
