<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Create User</title>
</head>
<body>
    <h2>Create New User</h2>
    
    <% 
        String error = request.getParameter("error");
        if ("empty".equals(error)) {
    %>
        <p style="color: red;">Username and password cannot be empty!</p>
    <% } else if ("exists".equals(error)) { %>
        <p style="color: red;">Username already exists!</p>
    <% } else if ("failed".equals(error)) { %>
        <p style="color: red;">Failed to create user. Please try again.</p>
    <% } %>
    
    <form action="createUser" method="post">
        <label>Username:</label>
        <input type="text" name="username" required><br><br>
        
        <label>Password:</label>
        <input type="password" name="password" required><br><br>
        
        <input type="submit" value="Create User">
    </form>
    
    <br>
    <a href="login.jsp">Back to Login</a>
</body>
</html>
