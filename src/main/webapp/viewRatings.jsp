<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.MovieDAO, model.Movie, java.util.Map" %>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    MovieDAO movieDAO = new MovieDAO();
    Map<String, Movie> movies = movieDAO.getAllMovies();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Ratings</title>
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
            max-width: 1000px;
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
        
        .subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 30px;
        }
        
        .movie-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .movie-card {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s, box-shadow 0.3s;
        }
        
        .movie-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
        }
        
        .movie-name {
            font-size: 18px;
            font-weight: bold;
            color: #333;
            margin-bottom: 15px;
            min-height: 50px;
        }
        
        .rating-info {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 10px;
        }
        
        .stars {
            color: #ffd700;
            font-size: 24px;
        }
        
        .rating-value {
            font-size: 24px;
            font-weight: bold;
            color: #667eea;
        }
        
        .rating-count {
            color: #666;
            font-size: 14px;
        }
        
        .no-ratings {
            text-align: center;
            color: #999;
            padding: 40px;
            font-size: 18px;
        }
        
        .links {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 30px;
            flex-wrap: wrap;
        }
        
        .links a {
            color: white;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            text-decoration: none;
            font-weight: 600;
            padding: 12px 30px;
            border-radius: 10px;
            transition: all 0.3s;
        }
        
        .links a:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3);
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
        <div class="icon">📊</div>
        <h2>Movie Ratings</h2>
        <p class="subtitle">See what others think about these movies</p>
        
        <% if (movies.isEmpty()) { %>
            <div class="no-ratings">No ratings available yet. Be the first to rate!</div>
        <% } else { %>
            <div class="movie-grid">
                <% for (Map.Entry<String, Movie> entry : movies.entrySet()) {
                    Movie movie = entry.getValue();
                    double avgRating = movie.getAverageRating();
                    int fullStars = (int) avgRating;
                    boolean hasHalfStar = (avgRating - fullStars) >= 0.5;
                %>
                    <div class="movie-card">
                        <div class="movie-name">🎬 <%= movie.getMovieName() %></div>
                        <div class="rating-info">
                            <div class="stars">
                                <% for (int i = 0; i < fullStars; i++) { %>⭐<% } %>
                                <% if (hasHalfStar) { %>⭐<% } %>
                            </div>
                            <div class="rating-value"><%= String.format("%.1f", avgRating) %></div>
                        </div>
                        <div class="rating-count">
                            <%= movie.getRatingCount() %> rating<%= movie.getRatingCount() != 1 ? "s" : "" %>
                        </div>
                    </div>
                <% } %>
            </div>
        <% } %>
        
        <div class="links">
            <a href="rateMovie.jsp">⭐ Rate a Movie</a>
            <a href="logout">🚪 Logout</a>
        </div>
    </div>
</body>
</html>
