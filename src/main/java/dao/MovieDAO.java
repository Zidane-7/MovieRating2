package dao;

import model.Movie;
import util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.Map;

public class MovieDAO {
    
    public Movie getMovie(String movieName) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT m.movie_name, " +
                        "COALESCE(AVG(r.rating), 0) as avg_rating, " +
                        "COUNT(r.id) as rating_count " +
                        "FROM movies m " +
                        "LEFT JOIN ratings r ON m.id = r.movie_id " +
                        "WHERE m.movie_name = ? " +
                        "GROUP BY m.id, m.movie_name";
            
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, movieName);
            rs = pstmt.executeQuery();
            
            if (rs.next()) {
                Movie movie = new Movie(rs.getString("movie_name"));
                movie.setRatingCount(rs.getInt("rating_count"));
                return movie;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return null;
    }
    
    public void addRating(String movieName, int rating, String username) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            conn = DBConnection.getConnection();
            
            // Get movie ID
            String getMovieIdSql = "SELECT id FROM movies WHERE movie_name = ?";
            pstmt = conn.prepareStatement(getMovieIdSql);
            pstmt.setString(1, movieName);
            rs = pstmt.executeQuery();
            
            int movieId = -1;
            if (rs.next()) {
                movieId = rs.getInt("id");
            }
            rs.close();
            pstmt.close();
            
            // Get user ID
            String getUserIdSql = "SELECT id FROM users WHERE username = ?";
            pstmt = conn.prepareStatement(getUserIdSql);
            pstmt.setString(1, username);
            rs = pstmt.executeQuery();
            
            int userId = -1;
            if (rs.next()) {
                userId = rs.getInt("id");
            }
            rs.close();
            pstmt.close();
            
            // Insert rating
            if (movieId != -1 && userId != -1) {
                String insertRatingSql = "INSERT INTO ratings (movie_id, user_id, rating) VALUES (?, ?, ?)";
                pstmt = conn.prepareStatement(insertRatingSql);
                pstmt.setInt(1, movieId);
                pstmt.setInt(2, userId);
                pstmt.setInt(3, rating);
                pstmt.executeUpdate();
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
    
    public Map<String, Movie> getAllMovies() {
        Map<String, Movie> movies = new HashMap<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            conn = DBConnection.getConnection();
            String sql = "SELECT m.movie_name, " +
                        "COALESCE(AVG(r.rating), 0) as avg_rating, " +
                        "COUNT(r.id) as rating_count " +
                        "FROM movies m " +
                        "LEFT JOIN ratings r ON m.id = r.movie_id " +
                        "GROUP BY m.id, m.movie_name " +
                        "ORDER BY m.movie_name";
            
            pstmt = conn.prepareStatement(sql);
            rs = pstmt.executeQuery();
            
            while (rs.next()) {
                String movieName = rs.getString("movie_name");
                Movie movie = new Movie(movieName);
                movie.setRatingCount(rs.getInt("rating_count"));
                double avgRating = rs.getDouble("avg_rating");
                if (movie.getRatingCount() > 0) {
                    movie.setTotalRating((int)(avgRating * movie.getRatingCount()));
                }
                movies.put(movieName, movie);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return movies;
    }
}
