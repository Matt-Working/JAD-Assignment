
package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;

@WebServlet("/LoginUser")
public class LoginUserServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private Connection getConnection() throws Exception {
        Class.forName("org.postgresql.Driver");
        return DriverManager.getConnection(
        		"jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007"
        );
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || password == null || email.isEmpty() || password.isEmpty()) {
            response.sendRedirect(request.getContextPath()
                    + "/assesment-ca1/public/login.jsp?err=empty");
            return;
        }

        try (Connection conn = getConnection();
             PreparedStatement pst = conn.prepareStatement(
                     "SELECT * FROM users WHERE email = ? AND password = ?")) {

            pst.setString(1, email);
            pst.setString(2, password);

            try (ResultSet rs = pst.executeQuery()) {
                if (rs.next()) {
                    HttpSession session = request.getSession(true);
                    session.setAttribute("sessUserID", rs.getString("email"));
                    session.setAttribute("sessUserName", rs.getString("name"));
                    session.setAttribute("sessUserRole", rs.getString("role"));

                    response.sendRedirect(request.getContextPath() + "/index.jsp");
                } else {
                    response.sendRedirect(request.getContextPath()
                            + "/assesment-ca1/public/login.jsp?err=invalid");
                }
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}