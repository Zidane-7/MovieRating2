<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.MovieDAO, model.Movie, java.util.Map" %>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Movie Ratings</title>
    </head>
<body>
    <div class="container">
        <h2>Movie Ratings</h2>
        
        <table>
            <tr>
                <th>Movie Name</th>
                <th>Average Rating</th>
                <th>Total Ratings</th>
            </tr>
            <%
                MovieDAO movieDAO = new MovieDAO();
                Map<String, Movie> movies = movieDAO.getAllMovies();
                for (Map.Entry<String, Movie> entry : movies.entrySet()) {
                    Movie movie = entry.getValue();
            %>
            <tr>
                <td><%= movie.getMovieName() %></td>
                <td><%= String.format("%.2f", movie.getAverageRating()) %></td>
                <td><%= movie.getRatingCount() %></td>
            </tr>
            <% } %>
        </table>
        
        <div class="links">
            <a href="rateMovie.jsp">Rate Another Movie</a> | 
            <a href="logout">Logout</a>
        </div>
    </div>
</body>
</html>
