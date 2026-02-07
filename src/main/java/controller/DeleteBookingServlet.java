package controller;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/DeleteBookingServlet")
public class DeleteBookingServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check login
        if (session == null || session.getAttribute("sessUserID") == null) {
            response.sendRedirect(request.getContextPath() +
                    "/assesment-ca1/public/login.jsp?msg=loginrequired");
            return;
        }

        String userEmail = (String) session.getAttribute("sessUserID");
        String bookingIdStr = request.getParameter("booking_id");

        if (bookingIdStr == null) {
            response.sendRedirect(request.getContextPath() + "/assesment-ca1/public/bookings.jsp?msg=invalid");
            return;
        }

        int bookingId = Integer.parseInt(bookingIdStr);

        try {
            Class.forName("org.postgresql.Driver");
            String connURL = "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007";

            try (Connection conn = DriverManager.getConnection(connURL)) {

                // Get user_id
                int userId = -1;
                PreparedStatement pstUser = conn.prepareStatement(
                        "SELECT user_id FROM users WHERE email = ?");
                pstUser.setString(1, userEmail);
                ResultSet rs = pstUser.executeQuery();

                if (rs.next()) {
                    userId = rs.getInt("user_id");
                } else {
                    response.sendRedirect(request.getContextPath() +
                            "/assesment-ca1/public/login.jsp?msg=loginrequired");
                    return;
                }

                // Delete only if booking belongs to user
                PreparedStatement pst = conn.prepareStatement(
                        "DELETE FROM bookings WHERE id = ? AND user_id = ?");
                pst.setInt(1, bookingId);
                pst.setInt(2, userId);
                pst.executeUpdate();
            }

            response.sendRedirect(request.getContextPath() +
                    "/assesment-ca1/public/bookings.jsp?msg=deleted");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error deleting booking: " + e);
        }
    }
}

