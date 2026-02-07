<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="java.sql.*"%>
<%@ page import="jakarta.servlet.http.HttpSession"%>

<%
    HttpSession sess = request.getSession(false);
    if (sess == null || sess.getAttribute("sessUserID") == null) {
        response.sendRedirect(request.getContextPath()
                + "/assesment-ca1/public/login.jsp?msg=loginrequired");
        return;
    }

    String userEmail = (String) sess.getAttribute("sessUserID");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Bookings</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body { background:#f6f4ff; font-family:'Poppins',sans-serif; }
        .page-wrapper { max-width:1100px; margin:40px auto; }
        .booking-card {
            background:#fff;
            padding:22px;
            border-radius:16px;
            box-shadow:0 10px 25px rgba(0,0,0,0.08);
            margin-bottom:20px;
        }
        .price-tag {
            background:#4b37b8;
            color:white;
            padding:6px 12px;
            border-radius:10px;
            font-size:0.9rem;
            font-weight:600;
            display:inline-block;
            margin-bottom:10px;
        }
    </style>
</head>

<body>
<jsp:include page="/assesment-ca1/public/header.jsp" />

<div class="page-wrapper">

    <a href="<%=request.getContextPath()%>/assesment-ca1/public/categories.jsp"
       class="btn btn-secondary mb-3">« Back to Services</a>

    <%
        String msg = request.getParameter("msg");
        if ("success".equals(msg)) {
    %>
        <div class="alert alert-success">Booking created successfully!</div>
    <% } else if ("deleted".equals(msg)) { %>
        <div class="alert alert-success">Booking deleted successfully!</div>
    <% } else if ("updated".equals(msg)) { %>
        <div class="alert alert-success">Booking updated successfully!</div>
    <% } else if ("datetaken".equals(msg)) { %>
        <div class="alert alert-danger">This date is already taken.</div>
    <% } %>

    <%
        try {
            Class.forName("org.postgresql.Driver");
            try (Connection conn = DriverManager.getConnection(
            		"jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007")) {

                int userId = -1;

                PreparedStatement pstUser = conn.prepareStatement(
                        "SELECT user_id FROM users WHERE email = ?");
                pstUser.setString(1, userEmail);
                ResultSet rsU = pstUser.executeQuery();

                if (rsU.next()) {
                    userId = rsU.getInt("user_id");
                }

                if (userId != -1) {

                    PreparedStatement pst = conn.prepareStatement(
                        "SELECT b.id, s.name AS service_name, s.price, b.booking_date, b.status " +
                        "FROM bookings b JOIN services s ON b.service_id = s.id " +
                        "WHERE b.user_id = ? ORDER BY b.booking_date"
                    );
                    pst.setInt(1, userId);

                    ResultSet rs = pst.executeQuery();

                    while (rs.next()) {
                        int bookingId = rs.getInt("id");
                        double price = rs.getDouble("price");
    %>

        <div class="booking-card">

            <span class="price-tag">S$ <%= String.format("%.2f", price) %></span>

            <h5><%= rs.getString("service_name") %></h5>

            <p><strong>Date:</strong> <%= rs.getDate("booking_date") %></p>
            <p><strong>Status:</strong> <%= rs.getString("status") %></p>

            <!-- Edit Form -->
            <form action="<%=request.getContextPath()%>/EditBookingServlet"
                  method="post" class="d-flex gap-2">

                <input type="hidden" name="booking_id" value="<%=bookingId%>">
                <input type="date" name="new_date" class="form-control" required>

                <button class="btn btn-warning">Edit</button>
            </form>

            <!-- Delete Form -->
            <form action="<%=request.getContextPath()%>/DeleteBookingServlet"
                  method="post" class="mt-2">

                <input type="hidden" name="booking_id" value="<%=bookingId%>">
                <button class="btn btn-danger"
                        onclick="return confirm('Delete this booking?');">
                    Delete
                </button>
            </form>
        </div>

    <%
                    }
                }
            }
        } catch (Exception e) {
            out.println("<p>Error loading: " + e + "</p>");
        }
    %>

</div>

<jsp:include page="/assesment-ca1/public/footer.jsp" />
</body>
</html>
