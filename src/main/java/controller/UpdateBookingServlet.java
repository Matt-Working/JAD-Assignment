package controller;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/UpdateBookingServlet")
public class UpdateBookingServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String bookingId = request.getParameter("bookingId");
        String userId = request.getParameter("userId");
        String serviceId = request.getParameter("serviceId");
        String date = request.getParameter("date");

        try {
            Class.forName("org.postgresql.Driver");
            String url = "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007";

            try (Connection conn = DriverManager.getConnection(url)) {

                PreparedStatement pst = conn.prepareStatement(
                    "UPDATE bookings SET service_id=?, booking_date=? WHERE id=?"
                );

                pst.setInt(1, Integer.parseInt(serviceId));
                pst.setDate(2, java.sql.Date.valueOf(date));
                pst.setInt(3, Integer.parseInt(bookingId));

                pst.executeUpdate();
            }

            response.sendRedirect("assesment-ca1/admin/memberManager.jsp?mode=edit&id=" + userId + "&msg=booking_updated");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("assesment-ca1/admin/memberManager.jsp?mode=edit&id=" + userId + "&err=db");
        }
    }
}


