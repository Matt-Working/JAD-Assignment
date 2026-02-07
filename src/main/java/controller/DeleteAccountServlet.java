package controller;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/DeleteAccountServlet")
public class DeleteAccountServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int userId = Integer.parseInt(request.getParameter("userId"));

        try {
            Class.forName("org.postgresql.Driver");
            String url = "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007";

            try (Connection conn = DriverManager.getConnection(url)) {

                PreparedStatement pst = conn.prepareStatement(
                    "DELETE FROM users WHERE user_id=?"
                );
                pst.setInt(1, userId);
                pst.executeUpdate();
            }

            // logout
            HttpSession session = request.getSession(false);
            if (session != null) session.invalidate();

            response.sendRedirect("assesment-ca1/public/login.jsp?msg=accountdeleted");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("assesment-ca1/public/profile.jsp?err=Deletion failed");
        }
    }
}
