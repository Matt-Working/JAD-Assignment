<%@ page session="true"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="java.sql.*"%>
<%@ page import="jakarta.servlet.http.HttpSession"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Care Service Categories</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body { background:#f6f4ff; font-family:"Poppins",sans-serif; }
        .page-wrapper { max-width:1100px; margin:40px auto; }
        .category-card {
            background:#fff; padding:28px; border-radius:16px;
            margin-bottom:30px; box-shadow:0 12px 30px rgba(0,0,0,0.08);
        }
        .service-box {
            background:#fff; border:1px solid #ddd; padding:20px;
            border-radius:14px; margin-top:18px;
        }
        .price-tag {
            background:#4b37b8;
            color:#fff;
            padding:5px 12px;
            border-radius:10px;
            font-size:0.9rem;
            font-weight:600;
            display:inline-block;
            margin-bottom:8px;
        }
        .book-btn {
            background:#4b37b8; border:none; padding:8px 20px;
            color:#fff; border-radius:10px; margin-top:10px;
        }
        .login-btn {
            background:#d62828; border:none; padding:8px 20px;
            color:#fff; border-radius:10px; margin-top:10px;
        }
        .is-invalid { border-color:#dc3545; background-color:#f8d7da; }
    </style>
</head>
<body>

<jsp:include page="/assesment-ca1/public/header.jsp" />

<div class="page-wrapper">

    <h2 class="text-center mb-4">Explore Our Care Services</h2>

    <%
        HttpSession sess = request.getSession();
        boolean loggedIn = (sess.getAttribute("sessUserID") != null);

        try (Connection conn = DriverManager.getConnection(
        		"jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007");
             PreparedStatement pstCat = conn.prepareStatement(
                     "SELECT id, name, description FROM categories ORDER BY id");
             ResultSet rsCat = pstCat.executeQuery()) {

            Class.forName("org.postgresql.Driver");

            while (rsCat.next()) {
                int categoryId = rsCat.getInt("id");
                String catName = rsCat.getString("name");
                String catDesc = rsCat.getString("description");
    %>

    <div class="category-card">
        <h4><%= catName %></h4>
        <p><%= catDesc %></p>

        <%
            try (PreparedStatement pstService = conn.prepareStatement(
                    "SELECT id, name, description, price FROM services WHERE category_id=? ORDER BY id")) {
                pstService.setInt(1, categoryId);
                try (ResultSet rsService = pstService.executeQuery()) {

                    while (rsService.next()) {
                        int svcId = rsService.getInt("id");
                        double price = rsService.getDouble("price");
        %>

        <div class="service-box">

            <!-- Price tag added -->
            <span class="price-tag">S$ <%= String.format("%.2f", price) %> / session</span>

            <h5><%= rsService.getString("name") %></h5>
            <p><%= rsService.getString("description") %></p>

            <% if (loggedIn) { %>
                <form action="<%= request.getContextPath() %>/BookAppointmentsServlet"
                      method="POST" class="book-form" data-service-id="<%= svcId %>">

                    <input type="hidden" name="service_id" value="<%= svcId %>">

                    <label><strong>Select Date:</strong></label>
                    <input type="date" name="booking_date"
                           class="form-control booking-date" required>

                    <small class="text-danger unavailable-msg" style="display:none;">
                        This date is already booked.
                    </small>

                    <button type="submit" class="book-btn">Book Appointment</button>
                </form>
            <% } else { %>
                <a href="<%= request.getContextPath() %>/assesment-ca1/public/login.jsp?msg=loginrequired">
                    <button class="login-btn">Login to Book</button>
                </a>
            <% } %>

        </div>

        <%
                    } // end service-loop
                }
            }
        %>
    </div>

    <%
            } // end category-loop
        } catch (Exception e) {
            out.println("<p>Error loading: " + e + "</p>");
        }
    %>

</div>

<jsp:include page="/assesment-ca1/public/footer.jsp" />

<script>
document.addEventListener("DOMContentLoaded", () => {
    const ctx = "<%= request.getContextPath() %>";

    document.querySelectorAll(".book-form").forEach(form => {
        const serviceId = form.dataset.serviceId;
        const dateInput = form.querySelector(".booking-date");
        const msg = form.querySelector(".unavailable-msg");

        let unavailable = [];

        dateInput.addEventListener("focus", () => {
            fetch(ctx + "/GetUnavailableDates?service_id=" + encodeURIComponent(serviceId))
                .then(r => r.json())
                .then(d => unavailable = d)
                .catch(err => console.error(err));
        });

        dateInput.addEventListener("change", () => {
            const selected = dateInput.value;
            if (unavailable.includes(selected)) {
                msg.style.display = "block";
                dateInput.classList.add("is-invalid");
                dateInput.value = "";
            } else {
                msg.style.display = "none";
                dateInput.classList.remove("is-invalid");
            }
        });
    });
});
</script>

</body>
</html>
