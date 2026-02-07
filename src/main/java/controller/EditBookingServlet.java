

package controller;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/EditBookingServlet")
public class EditBookingServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("sessUserID") == null) {
            response.sendRedirect(request.getContextPath() +
                    "/assesment-ca1/public/login.jsp?msg=loginrequired");
            return;
        }

        String userEmail = (String) session.getAttribute("sessUserID");
        String bookingIdStr = request.getParameter("booking_id");
        String newDate = request.getParameter("new_date");

        if (bookingIdStr == null || newDate == null || newDate.isEmpty()) {
            response.sendRedirect(request.getContextPath() +
                    "/assesment-ca1/public/bookings.jsp?msg=invalid");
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
                ResultSet rsUser = pstUser.executeQuery();
                if (rsUser.next()) {
                    userId = rsUser.getInt("user_id");
                } else {
                    response.sendRedirect(request.getContextPath() +
                            "/assesment-ca1/public/login.jsp?msg=loginrequired");
                    return;
                }

                // Check if booking belongs to user
                PreparedStatement pst1 = conn.prepareStatement(
                        "SELECT service_id FROM bookings WHERE id = ? AND user_id = ?");
                pst1.setInt(1, bookingId);
                pst1.setInt(2, userId);
                ResultSet rs = pst1.executeQuery();

                if (!rs.next()) {
                    response.sendRedirect(request.getContextPath() +
                            "/assesment-ca1/public/bookings.jsp?msg=invalid");
                    return;
                }

                int serviceId = rs.getInt("service_id");

                // Check if date is taken
                PreparedStatement pst2 = conn.prepareStatement(
                        "SELECT COUNT(*) FROM bookings WHERE service_id = ? AND booking_date = ? AND id <> ?");
                pst2.setInt(1, serviceId);
                pst2.setDate(2, Date.valueOf(newDate));
                pst2.setInt(3, bookingId);

                ResultSet rsCheck = pst2.executeQuery();
                rsCheck.next();

                if (rsCheck.getInt(1) > 0) {
                    response.sendRedirect(request.getContextPath() +
                            "/assesment-ca1/public/bookings.jsp?msg=datetaken");
                    return;
                }

                // Update date
                PreparedStatement pst3 = conn.prepareStatement(
                        "UPDATE bookings SET booking_date = ? WHERE id = ? AND user_id = ?");
                pst3.setDate(1, Date.valueOf(newDate));
                pst3.setInt(2, bookingId);
                pst3.setInt(3, userId);
                pst3.executeUpdate();
            }

            response.sendRedirect(request.getContextPath() +
                    "/assesment-ca1/public/bookings.jsp?msg=updated");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error updating booking: " + e);
        }
    }
}