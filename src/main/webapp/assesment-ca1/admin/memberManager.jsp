<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, java.util.*, java.text.SimpleDateFormat" %>

<%
    request.setCharacterEncoding("UTF-8");

    // PAGE STATE
    String mode = request.getParameter("mode");
    if (mode == null) mode = "create";

    String selectedId = request.getParameter("id");
    String search = request.getParameter("search");
    String msg = request.getParameter("msg");
    String err = request.getParameter("err");

    // DATE + GREETING
    String today = new SimpleDateFormat("EEEE, MMMM dd yyyy").format(new java.util.Date());
    int hr = Calendar.getInstance().get(Calendar.HOUR_OF_DAY);
    String greeting = hr < 12 ? "Good Morning" : (hr < 17 ? "Good Afternoon" : "Good Evening");

    // FORM VALUES
    String formName = "";
    String formEmail = "";
    String formPassword = "";
    String formRole = "member"; // default

    // If editing, load user data
    if (mode.equals("edit") && selectedId != null) {

        try (Connection conn = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007")) {

            PreparedStatement pst = conn.prepareStatement(
                "SELECT name, email, password, role FROM users WHERE user_id=?"
            );
            pst.setInt(1, Integer.parseInt(selectedId));

            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                formName = rs.getString("name");
                formEmail = rs.getString("email");
                formPassword = rs.getString("password");
                formRole = rs.getString("role");
            }

        } catch (Exception ignored) {}
    }

    /* ---------------- BAR GRAPH ---------------- */

    int selectedMonth;
    Calendar cal = Calendar.getInstance();
    String mParam = request.getParameter("month");

    selectedMonth = (mParam != null) ? Integer.parseInt(mParam)
                                    : cal.get(Calendar.MONTH) + 1;

    cal.set(Calendar.MONTH, selectedMonth - 1);
    int daysInMonth = cal.getActualMaximum(Calendar.DAY_OF_MONTH);

    int[] bookingsPerDay = new int[daysInMonth];

    if (mode.equals("edit") && selectedId != null) {

        try (Connection conn = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007")) {

            PreparedStatement pst = conn.prepareStatement(
                "SELECT booking_date FROM bookings WHERE user_id=?"
            );
            pst.setInt(1, Integer.parseInt(selectedId));
            ResultSet rs = pst.executeQuery();

            while (rs.next()) {
                java.sql.Date bd = rs.getDate("booking_date");
                Calendar c = Calendar.getInstance();
                c.setTime(bd);

                if ((c.get(Calendar.MONTH) + 1) == selectedMonth) {
                    int day = c.get(Calendar.DAY_OF_MONTH);
                    bookingsPerDay[day - 1]++;
                }
            }

        } catch (Exception ignored) {}
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Member Management</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/memberadmin.css">
</head>

<body>

<a class="btn-back" href="adminIndex.jsp">← Back</a>

<div class="admin-hero">
    <h1><%= today %></h1>
    <p><%= greeting %>, Admin</p>
</div>

<!-- SUCCESS / ERROR -->
<% if (msg != null) { %>
<div class="alert-success"><%= msg %></div>
<% } %>

<% if (err != null) { %>
<div class="alert-error"><%= err %></div>
<% } %>

<section class="admin-section">

    <h2>Member Management</h2>

    <!-- SEARCH -->
    <form class="search-bar" method="get">
        <input type="hidden" name="mode" value="create">
        <input type="text" name="search" placeholder="Search by name or email"
               value="<%= search != null ? search : "" %>">
        <button type="submit">Search</button>
        <a class="btn-cancel" href="memberManager.jsp">Clear</a>
    </form>

    <div class="member-layout">

        <!-- LEFT SIDE: MEMBER LIST -->
        <div class="member-left">
            <table class="member-table">
                <tr>
                    <th>ID</th><th>Name</th><th>Email</th><th>Role</th><th>Actions</th>
                </tr>

                <%
                    try (Connection conn = DriverManager.getConnection(
                        "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007")) {

                        PreparedStatement pst;

                        if (search != null && !search.isBlank()) {
                            pst = conn.prepareStatement(
                                "SELECT user_id,name,email,role FROM users " +
                                "WHERE LOWER(name) LIKE LOWER(?) OR LOWER(email) LIKE LOWER(?)"
                            );
                            pst.setString(1, "%" + search + "%");
                            pst.setString(2, "%" + search + "%");

                        } else {
                            pst = conn.prepareStatement(
                                "SELECT user_id,name,email,role FROM users ORDER BY user_id"
                            );
                        }

                        ResultSet rs = pst.executeQuery();

                        while (rs.next()) {
                %>

                <tr>
                    <td><%= rs.getInt("user_id") %></td>
                    <td><%= rs.getString("name") %></td>
                    <td><%= rs.getString("email") %></td>
                    <td><%= rs.getString("role") %></td>

                    <td>
                        <a class="btn-edit"
                           href="memberManager.jsp?mode=edit&id=<%= rs.getInt("user_id") %>">
                           Edit
                        </a>

                        <a class="btn-delete"
                           href="<%= request.getContextPath() %>/DeleteMemberServlet?id=<%= rs.getInt("user_id") %>"
                           onclick="return confirm('Delete this member?')">
                           Delete
                        </a>
                    </td>
                </tr>

                <% } } catch (Exception ignored) {} %>

            </table>
        </div>

        <!-- RIGHT SIDE: FORM -->
        <div class="member-right">

            <div class="crud-container">
                <h2><%= mode.equals("edit") ? "Edit Member" : "Create Member" %></h2>

                <form action="<%= request.getContextPath() %>/<%= mode.equals("edit") ? "UpdateMemberServlet" : "AddMemberServlet" %>"
                      method="post">

                    <% if (mode.equals("edit")) { %>
                        <input type="hidden" name="userId" value="<%= selectedId %>">
                    <% } %>

                    <label>Name</label>
                    <input type="text" name="name" required value="<%= formName %>">

                    <label>Email</label>
                    <input type="email" name="email" required value="<%= formEmail %>">

                    <label>Password</label>
                    <input type="text" name="password" required value="<%= formPassword %>">

                    <label>Role</label>
                    <div class="role-options">
                        <label><input type="radio" name="role" value="member"
                            <%= "member".equals(formRole) ? "checked" : "" %>> Member</label>

                        <label><input type="radio" name="role" value="admin"
                            <%= "admin".equals(formRole) ? "checked" : "" %>> Admin</label>
                    </div>

                    <button class="btn-save">
                        <%= mode.equals("edit") ? "Update Member" : "Create Member" %>
                    </button>
                </form>
            </div>

        </div>
    </div>

    <!-- EXTRA SECTIONS FOR EDIT MODE -->
    <% if (mode.equals("edit") && selectedId != null) { %>

        <!-- MONTH PICKER -->
        <form method="get" class="month-select">
            <input type="hidden" name="mode" value="edit">
            <input type="hidden" name="id" value="<%= selectedId %>">

            <label>Select Month:</label>
            <select name="month" onchange="this.form.submit()">
                <% for (int m = 1; m <= 12; m++) { %>
                    <option value="<%= m %>" <%= (m == selectedMonth ? "selected" : "") %>>
                        <%= new SimpleDateFormat("MMMM").format(new java.util.Date(0, m - 1, 1)) %>
                    </option>
                <% } %>
            </select>
        </form>

        <!-- BAR GRAPH -->
        <h2>Booking Activity</h2>
        <div class="bar-graph">

            <%
                int max = 1;
                for (int v : bookingsPerDay)
                    if (v > max) max = v;
            %>

            <div class="bars-container">
                <% for (int i = 0; i < bookingsPerDay.length; i++) {
                       int height = (int) ((bookingsPerDay[i] * 100.0) / max);
                %>
                <div class="bar" style="height:<%= height %>%;">
                    <span class="bar-label"><%= bookingsPerDay[i] %></span>
                </div>
                <% } %>
            </div>

            <div class="days-container">
                <% for (int i = 1; i <= bookingsPerDay.length; i++) { %>
                    <span class="day-label"><%= i %></span>
                <% } %>
            </div>

        </div>

        <!-- BOOKING LIST -->
        <h2>Bookings</h2>

        <a class="btn-add"
           href="memberManager.jsp?mode=addBooking&id=<%= selectedId %>">
           + Add Booking
        </a>

        <table class="member-table">
            <tr>
                <th>ID</th><th>Service</th><th>Date</th><th>Status</th><th>Actions</th>
            </tr>

            <%
                try (Connection conn = DriverManager.getConnection(
                    "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007")) {

                    PreparedStatement pst = conn.prepareStatement(
                        "SELECT b.id, s.name AS service, b.booking_date, b.status " +
                        "FROM bookings b JOIN services s ON b.service_id=s.id " +
                        "WHERE b.user_id=? ORDER BY b.booking_date DESC"
                    );
                    pst.setInt(1, Integer.parseInt(selectedId));

                    ResultSet rs = pst.executeQuery();
                    while (rs.next()) {
            %>

            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("service") %></td>
                <td><%= rs.getDate("booking_date") %></td>
                <td><%= rs.getString("status") %></td>

                <td>
                    <a class="btn-edit"
                       href="memberManager.jsp?mode=editBooking&id=<%= selectedId %>&bid=<%= rs.getInt("id") %>">
                       Edit
                    </a>
                    <a class="btn-delete"
                       href="<%= request.getContextPath() %>/RemoveBookingServlet?id=<%= rs.getInt("id") %>&uid=<%= selectedId %>"
                       onclick="return confirm('Delete this booking?')">
                       Delete
                    </a>
                </td>
            </tr>

            <% } } catch (Exception ignored) {} %>

        </table>

    <% } %>

    <!-- ADD BOOKING -->
    <% if (mode.equals("addBooking") && selectedId != null) { %>

        <div class="crud-container">
            <h2>Add Booking</h2>

            <form action="<%= request.getContextPath() %>/AddBookingServlet" method="post">

                <input type="hidden" name="userId" value="<%= selectedId %>">

                <label>Service</label>
                <select name="serviceId">
                    <%
                        try (Connection conn = DriverManager.getConnection(
                            "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007")) {

                            PreparedStatement pst = conn.prepareStatement("SELECT id,name FROM services");
                            ResultSet rs = pst.executeQuery();

                            while (rs.next()) {
                    %>
                    <option value="<%= rs.getInt("id") %>"><%= rs.getString("name") %></option>
                    <% } } catch (Exception ignored) {} %>
                </select>

                <label>Date</label>
                <input type="date" name="date" required>

                <button class="btn-save">Add Booking</button>
                <a class="btn-cancel" href="memberManager.jsp?mode=edit&id=<%= selectedId %>">Cancel</a>
            </form>
        </div>

    <% } %>

    <!-- EDIT BOOKING -->
    <% if (mode.equals("editBooking") && selectedId != null) {

        String bid = request.getParameter("bid");
        String serviceVal = "";
        String dateVal = "";

        try (Connection conn = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007")) {

            PreparedStatement pst = conn.prepareStatement(
                "SELECT service_id, booking_date FROM bookings WHERE id=?"
            );
            pst.setInt(1, Integer.parseInt(bid));
            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                serviceVal = rs.getString("service_id");
                dateVal = rs.getString("booking_date");
            }

        } catch (Exception ignored) {}
    %>

        <div class="crud-container">
            <h2>Edit Booking</h2>

            <form action="<%= request.getContextPath() %>/UpdateBookingServlet" method="post">

                <input type="hidden" name="bookingId" value="<%= bid %>">
                <input type="hidden" name="userId" value="<%= selectedId %>">

                <label>Service</label>
                <select name="serviceId">
                    <%
                        try (Connection conn = DriverManager.getConnection(
                                "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007")) {

                            PreparedStatement pst = conn.prepareStatement("SELECT id,name FROM services");
                            ResultSet rs = pst.executeQuery();

                            while (rs.next()) {
                    %>
                    <option value="<%= rs.getInt("id") %>"
                        <%= serviceVal.equals(String.valueOf(rs.getInt("id"))) ? "selected" : "" %>>
                        <%= rs.getString("name") %>
                    </option>
                    <% } } catch (Exception ignored) {} %>
                </select>

                <label>Date</label>
                <input type="date" name="date" value="<%= dateVal %>" required>

                <button class="btn-save">Save Changes</button>
                <a class="btn-cancel" href="memberManager.jsp?mode=edit&id=<%= selectedId %>">Cancel</a>

            </form>
        </div>

    <% } %>

</section>

</body>
</html>
