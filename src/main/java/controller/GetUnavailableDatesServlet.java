
package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/GetUnavailableDates")
public class GetUnavailableDatesServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private Connection getConnection() throws Exception {
        Class.forName("org.postgresql.Driver");
        return DriverManager.getConnection(
        		"jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007"
        );
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String serviceIdStr = request.getParameter("service_id");

        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();

        if (serviceIdStr == null || serviceIdStr.isBlank()) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.print("[]");
            return;
        }

        int serviceId = Integer.parseInt(serviceIdStr);

        try (Connection conn = getConnection();
             PreparedStatement pst = conn.prepareStatement(
                     "SELECT booking_date FROM bookings WHERE service_id = ?")) {

            pst.setInt(1, serviceId);

            List<String> dates = new ArrayList<>();
            try (ResultSet rs = pst.executeQuery()) {
                while (rs.next()) {
                    Date d = rs.getDate("booking_date");
                    if (d != null) {
                        dates.add(d.toString()); // YYYY-MM-DD
                    }
                }
            }

            StringBuilder json = new StringBuilder("[");
            for (int i = 0; i < dates.size(); i++) {
                if (i > 0) json.append(',');
                json.append('"').append(dates.get(i)).append('"');
            }
            json.append(']');

            out.print(json.toString());

        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print("[]");
        }
    }
}