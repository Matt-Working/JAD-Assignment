package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;

@WebServlet("/BookAppointmentsServlet")
public class BookAppointmentsServlet extends HttpServlet {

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

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("sessUserID") == null) {
            response.sendRedirect(request.getContextPath()
                    + "/assesment-ca1/public/login.jsp?msg=loginrequired");
            return;
        }

        String userEmail   = (String) session.getAttribute("sessUserID");
        String serviceIdStr = request.getParameter("service_id");
        String bookingDate  = request.getParameter("booking_date");

        if (serviceIdStr == null || serviceIdStr.isBlank()
                || bookingDate == null || bookingDate.isBlank()) {
            response.sendRedirect(request.getContextPath()
                    + "/assesment-ca1/public/categories.jsp?msg=invalid");
            return;
        }

        try (Connection conn = getConnection()) {

            int serviceId = Integer.parseInt(serviceIdStr);

            // --- get user_id from email ---
            int userId;
            try (PreparedStatement pst = conn.prepareStatement(
                    "SELECT user_id FROM users WHERE email = ?")) {
                pst.setString(1, userEmail);
                try (ResultSet rs = pst.executeQuery()) {
                    if (!rs.next()) {
                        response.sendRedirect(request.getContextPath()
                                + "/assesment-ca1/public/login.jsp?msg=loginrequired");
                        return;
                    }
                    userId = rs.getInt("user_id");
                }
            }

            // --- check if date already booked ---
            try (PreparedStatement pst = conn.prepareStatement(
                    "SELECT COUNT(*) FROM bookings WHERE service_id = ? AND booking_date = ?")) {
                pst.setInt(1, serviceId);
                pst.setDate(2, Date.valueOf(bookingDate));
                try (ResultSet rs = pst.executeQuery()) {
                    rs.next();
                    if (rs.getInt(1) > 0) {
                        response.sendRedirect(request.getContextPath()
                                + "/assesment-ca1/public/categories.jsp?msg=datetaken");
                        return;
                    }
                }
            }

            // --- insert booking ---
            try (PreparedStatement pst = conn.prepareStatement(
                    "INSERT INTO bookings (user_id, service_id, booking_date, status) " +
                            "VALUES (?, ?, ?, 'Booked')")) {
                pst.setInt(1, userId);
                pst.setInt(2, serviceId);
                pst.setDate(3, Date.valueOf(bookingDate));
                pst.executeUpdate();
            }

            response.sendRedirect(request.getContextPath()
                    + "/assesment-ca1/public/bookings.jsp?msg=success");

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
