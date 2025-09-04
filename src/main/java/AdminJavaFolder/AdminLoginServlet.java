package AdminJavaFolder;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class AdminLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final String ADMIN_NAME = "Khushi";
    private static final String ADMIN_EMAIL = "khushi@gmail.com";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("anmae");
        String email = request.getParameter("aemail");

        // Validate input
        if (name == null || name.trim().isEmpty() || email == null || !email.matches("^[\\w-\\.]+@([\\w-]+\\.)+[\\w-]{2,4}$")) {
            response.getWriter().print("Invalid name or email. Please try again.");
            return;
        }

        HttpSession session = request.getSession();
        // Check if provided name and email match the fixed admin credentials
        if (name.trim().equals(ADMIN_NAME) && email.equals(ADMIN_EMAIL)) {
            // Credentials match, set session attributes and redirect to admin home
            session.setAttribute("adminEmail", email);
            session.setAttribute("adminName", name.trim());
            response.sendRedirect(request.getContextPath() + "/admin/admin_home.jsp");
        } else {
            // Credentials do not match, redirect to index.jsp
            response.sendRedirect(request.getContextPath() + "/index.jsp");
        }
    }
}