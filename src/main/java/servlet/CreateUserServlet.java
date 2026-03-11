package servlet;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import dao.UserDAO;

@WebServlet("/createUser")
public class CreateUserServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        if (username == null || username.trim().isEmpty() || 
            password == null || password.trim().isEmpty()) {
            response.sendRedirect("createUser.jsp?error=empty");
            return;
        }
        
        if (userDAO.userExists(username)) {
            response.sendRedirect("createUser.jsp?error=exists");
        } else if (userDAO.createUser(username, password)) {
            response.sendRedirect("login.jsp?success=created");
        } else {
            response.sendRedirect("createUser.jsp?error=failed");
        }
    }
}
