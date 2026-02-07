package controller;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/AddBookingServlet")
public class AddBookingServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String userId = request.getParameter("userId");
        String serviceId = request.getParameter("serviceId");
        String date = request.getParameter("date");

        try {
            Class.forName("org.postgresql.Driver");
            String url = "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007";

            try (Connection conn = DriverManager.getConnection(url)) {

                PreparedStatement pst = conn.prepareStatement(
                    "INSERT INTO bookings (user_id, service_id, booking_date, status) VALUES (?, ?, ?, 'Booked')"
                );

                pst.setInt(1, Integer.parseInt(userId));
                pst.setInt(2, Integer.parseInt(serviceId));
                pst.setDate(3, java.sql.Date.valueOf(date));

                pst.executeUpdate();
            }

            response.sendRedirect("assesment-ca1/admin/memberManager.jsp?mode=edit&id=" + userId + "&msg=booking_added");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("assesment-ca1/admin/memberManager.jsp?mode=edit&id=" + userId + "&err=db");
        }
    }
}

