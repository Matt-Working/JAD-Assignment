package controller;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/DeleteMemberServlet")
public class DeleteMemberServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");

        try {
            Class.forName("org.postgresql.Driver");

            String url = "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007";

            try (Connection conn = DriverManager.getConnection(url)) {

                // delete bookings first (FK)
                PreparedStatement pst1 = conn.prepareStatement(
                    "DELETE FROM bookings WHERE user_id=?"
                );
                pst1.setInt(1, Integer.parseInt(id));
                pst1.executeUpdate();

                // delete user
                PreparedStatement pst2 = conn.prepareStatement(
                    "DELETE FROM users WHERE user_id=?"
                );
                pst2.setInt(1, Integer.parseInt(id));
                pst2.executeUpdate();
            }

            response.sendRedirect("assesment-ca1/admin/memberManager.jsp?msg=deleted");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("assesment-ca1/admin/memberManager.jsp?err=db");
        }
    }
}
