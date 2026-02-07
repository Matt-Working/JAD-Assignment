package controller;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/UpdateProfileServlet")
public class UpdateProfileServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        int userId = Integer.parseInt(request.getParameter("userId"));

        try {
            Class.forName("org.postgresql.Driver");
            String url = "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007";

            try (Connection conn = DriverManager.getConnection(url)) {

                // Check if email exists for other user
                PreparedStatement chk = conn.prepareStatement(
                    "SELECT user_id FROM users WHERE email = ? AND user_id != ?"
                );
                chk.setString(1, email);
                chk.setInt(2, userId);

                ResultSet rs = chk.executeQuery();
                if (rs.next()) {
                    response.sendRedirect("assesment-ca1/public/profile.jsp?err=Email already taken");
                    return;
                }

                // Update user
                PreparedStatement pst = conn.prepareStatement(
                    "UPDATE users SET name=?, email=?, password=? WHERE user_id=?"
                );

                pst.setString(1, name);
                pst.setString(2, email);
                pst.setString(3, password);
                pst.setInt(4, userId);

                pst.executeUpdate();

                // Update session email
                HttpSession session = request.getSession();
                session.setAttribute("sessUserID", email);

                response.sendRedirect("assesment-ca1/public/profile.jsp?msg=Updated successfully");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("assesment-ca1/public/profile.jsp?err=Update failed");
        }
    }
}
