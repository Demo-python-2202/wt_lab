import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        // Simple server-side validation (optional, but recommended)
        if (email == null || email.isEmpty() || password == null || password.isEmpty()) {
            out.println("<h2>Registration failed: Missing required fields.</h2>");
            return;
        }
        out.println("<h2>Registration successful!</h2>");
        out.println("<p>Email: " + email + "</p>");
    }
}
