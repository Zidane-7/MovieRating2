<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String[] movies = {
        "The Shawshank Redemption",
        "The Godfather",
        "The Dark Knight",
        "Pulp Fiction",
        "Forrest Gump",
        "Inception",
        "The Matrix",
        "Interstellar",
        "The Lord of the Rings",
        "Fight Club"
    };
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Rate a Movie</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }
        
        .container {
            max-width: 800px;
            margin: 0 auto;
            background: white;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            animation: slideIn 0.5s ease-out;
        }
        
        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(-30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        h2 {
            color: #333;
            text-align: center;
            margin-bottom: 10px;
            font-size: 32px;
        }
        
        .welcome {
            text-align: center;
            color: #667eea;
            font-size: 18px;
            margin-bottom: 30px;
            font-weight: 600;
        }
        
        .form-group {
            margin-bottom: 25px;
        }
        
        label {
            display: block;
            margin-bottom: 10px;
            color: #555;
            font-weight: 600;
            font-size: 16px;
        }
        
        select {
            width: 100%;
            padding: 15px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            font-size: 16px;
            background: white;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        select:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }
        
        .rating-container {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin: 20px 0;
        }
        
        .star-rating {
            display: flex;
            gap: 10px;
            font-size: 40px;
            cursor: pointer;
        }
        
        .star {
            color: #ddd;
            transition: color 0.2s;
        }
        
        .star:hover,
        .star.active {
            color: #ffd700;
        }
        
        input[type="number"] {
            width: 100%;
            padding: 15px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            font-size: 16px;
            transition: all 0.3s;
        }
        
        input[type="number"]:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }
        
        input[type="submit"] {
            width: 100%;
            padding: 15px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 18px;
            font-weight: bold;
            cursor: pointer;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        
        input[type="submit"]:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3);
        }
        
        .error {
            background: #fee;
            color: #c33;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            text-align: center;
            border-left: 4px solid #c33;
        }
        
        .links {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 30px;
            flex-wrap: wrap;
        }
        
        .links a {
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
            padding: 10px 20px;
            border-radius: 8px;
            transition: all 0.3s;
        }
        
        .links a:hover {
            background: #f0f0f0;
        }
        
        .delete-link {
            color: #c33 !important;
        }
        
        .icon {
            text-align: center;
            font-size: 50px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="icon">🎬</div>
        <h2>Rate a Movie</h2>
        <p class="welcome">Welcome, <%= session.getAttribute("username") %>! 👋</p>
        
        <% 
            String error = request.getParameter("error");
            if (error != null) { 
                if ("deleteFailed".equals(error)) {
        %>
                    <div class="error">Failed to delete user!</div>
        <%      } else { %>
                    <div class="error">Invalid rating! Please enter a value between 1 and 5.</div>
        <%      }
            }
        %>
        
        <form action="submitRating" method="post">
            <div class="form-group">
                <label>🎥 Select Movie:</label>
                <select name="movieName" required>
                    <option value="">-- Choose a movie --</option>
                    <% for (String movie : movies) { %>
                        <option value="<%= movie %>"><%= movie %></option>
                    <% } %>
                </select>
            </div>
            
            <div class="form-group">
                <label>⭐ Rating (1-5):</label>
                <input type="number" name="rating" min="1" max="5" required>
            </div>
            
            <input type="submit" value="Submit Rating">
        </form>
        
        <div class="links">
            <a href="viewRatings.jsp">📊 View All Ratings</a>
            <a href="logout">🚪 Logout</a>
            <a href="#" class="delete-link" onclick="if(confirm('Are you sure you want to delete your account? This action cannot be undone.')) { document.getElementById('deleteForm').submit(); } return false;">🗑️ Delete Account</a>
        </div>
        
        <form id="deleteForm" action="deleteUser" method="post" style="display: none;"></form>
    </div>
</body>
</html>
