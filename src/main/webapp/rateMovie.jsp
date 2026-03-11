<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Rate a Movie</title>
    
</head>
<body>
    <div class="container">
        <h2>Rate a Movie</h2>
        <p class="welcome">Welcome, <%= session.getAttribute("username") %>!</p>
        
        <form action="submitRating" method="post">
            <label>Select Movie:</label>
            <select name="movieName" required>
                <option value="">-- Choose a movie --</option>
                <% for (int i = 1; i <= 10; i++) { %>
                    <option value="movie<%= i %>">movie<%= i %></option>
                <% } %>
            </select>
            
            <label>Rating (1-5):</label>
            <input type="number" name="rating" min="1" max="5" required>
            
            <input type="submit" value="Submit Rating">
        </form>
        
        <% 
            String error = request.getParameter("error");
            if (error != null) { 
                if ("deleteFailed".equals(error)) {
        %>
                    <p class="error">Failed to delete user!</p>
        <%      } else { %>
                    <p class="error">Invalid rating! Please enter a value between 1 and 5.</p>
        <%      }
            }
        %>
        
        <div class="links">
            <a href="viewRatings.jsp">View All Ratings</a> | 
            <a href="logout">Logout</a> | 
            <a href="#" onclick="if(confirm('Are you sure you want to delete your account? This action cannot be undone.')) { document.getElementById('deleteForm').submit(); } return false;">Delete Account</a>
        </div>
        
        <form id="deleteForm" action="deleteUser" method="post" style="display: none;"></form>
    </div>
</body>
</html>
