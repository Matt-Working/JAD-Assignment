package controller;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/RemoveBookingServlet")
public class RemoveBookingServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String bookingId = request.getParameter("id");
        String userId = request.getParameter("uid");

        try {
            Class.forName("org.postgresql.Driver");
            String url = "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007";

            try (Connection conn = DriverManager.getConnection(url)) {

                PreparedStatement pst = conn.prepareStatement(
                    "DELETE FROM bookings WHERE id=?"
                );
                pst.setInt(1, Integer.parseInt(bookingId));

                pst.executeUpdate();
            }

            response.sendRedirect("assesment-ca1/admin/memberManager.jsp?mode=edit&id=" + userId + "&msg=booking_deleted");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("assesment-ca1/admin/memberManager.jsp?mode=edit&id=" + userId + "&err=db");
        }
    }
}


