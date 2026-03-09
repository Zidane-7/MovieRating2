package servlet;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import dao.MovieDAO;

@WebServlet("/submitRating")
public class RatingServlet extends HttpServlet {
    private MovieDAO movieDAO = new MovieDAO();
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String username = (String) session.getAttribute("username");
        String movieName = request.getParameter("movieName");
        String ratingStr = request.getParameter("rating");
        
        if (movieName != null && ratingStr != null) {
            try {
                int rating = Integer.parseInt(ratingStr);
                if (rating >= 1 && rating <= 5) {
                    movieDAO.addRating(movieName, rating, username);
                    response.sendRedirect("viewRatings.jsp");
                } else {
                    response.sendRedirect("rateMovie.jsp?error=1");
                }
            } catch (NumberFormatException e) {
                response.sendRedirect("rateMovie.jsp?error=1");
            }
        } else {
            response.sendRedirect("rateMovie.jsp?error=1");
        }
    }
}
