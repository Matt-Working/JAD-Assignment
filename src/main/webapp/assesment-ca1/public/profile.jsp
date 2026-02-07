<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, java.text.SimpleDateFormat, java.util.*" %>

<%
    // Check session
    HttpSession sess = request.getSession(false);
    if (sess == null || sess.getAttribute("sessUserID") == null) {
        response.sendRedirect(request.getContextPath() + "/assesment-ca1/public/login.jsp?msg=loginrequired");
        return;
    }

    String email = (String) sess.getAttribute("sessUserID");
    String name = "";
    String password = "";
    int userId = -1;

    // Load user details
    try (Connection conn = DriverManager.getConnection(
            "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007")) {

        PreparedStatement pst = conn.prepareStatement(
            "SELECT user_id, name, email, password FROM users WHERE email = ?"
        );
        pst.setString(1, email);

        ResultSet rs = pst.executeQuery();
        if (rs.next()) {
            userId = rs.getInt("user_id");
            name = rs.getString("name");
            email = rs.getString("email");
            password = rs.getString("password");
        }
    } catch (Exception e) {}

    // Date + greeting
    String today = new SimpleDateFormat("EEEE, MMMM dd yyyy").format(new java.util.Date());
    int hr = Calendar.getInstance().get(Calendar.HOUR_OF_DAY);
    String greeting = hr < 12 ? "Good Morning" : (hr < 17 ? "Good Afternoon" : "Good Evening");

    String msg = request.getParameter("msg");
    String err = request.getParameter("err");
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Profile</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/profile.css">
</head>

<body>

<a class="btn-back" href="<%= request.getContextPath() %>/index.jsp"> Back</a>

<div class="profile-hero">
    <h1><%= today %></h1>
    <p><%= greeting %>, <%= name %></p>
</div>

<% if (msg != null) { %>
<div class="alert-success"><%= msg %></div>
<% } %>
<% if (err != null) { %>
<div class="alert-error"><%= err %></div>
<% } %>

<div class="profile-container">

    <!-- PROFILE FORM -->
    <div class="profile-form">
        <h2>Update Profile</h2>

        <form method="post" action="<%= request.getContextPath() %>/UpdateProfileServlet">

            <input type="hidden" name="userId" value="<%= userId %>">

            <label>Name</label>
            <input type="text" name="name" required value="<%= name %>">

            <label>Email</label>
            <input type="email" name="email" required value="<%= email %>">

            <label>Password</label>
            <input type="text" name="password" required value="<%= password %>">

            <button class="btn-save">Save Changes</button>
        </form>

        <!-- DELETE ACCOUNT -->
        <form action="<%= request.getContextPath() %>/DeleteAccountServlet" method="post"
              onsubmit="return confirm('Are you sure you want to delete your account? All bookings will be deleted.')">

            <input type="hidden" name="userId" value="<%= userId %>">

            <button class="btn-delete-account">Delete Account</button>
        </form>

    </div>

    <!-- LATEST BOOKINGS -->
    <div class="profile-bookings">
        <h2>Recent Bookings</h2>

        <table>
            <tr>
                <th>Service</th>
                <th>Date</th>
                <th>Status</th>
            </tr>

            <%
                try (Connection conn = DriverManager.getConnection(
                        "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007")) {

                    PreparedStatement pst = conn.prepareStatement(
                        "SELECT s.name AS service, b.booking_date, b.status " +
                        "FROM bookings b JOIN services s ON b.service_id = s.id " +
                        "WHERE b.user_id = ? ORDER BY b.booking_date DESC LIMIT 5"
                    );
                    pst.setInt(1, userId);

                    ResultSet rs = pst.executeQuery();
                    while (rs.next()) {
            %>

            <tr>
                <td><%= rs.getString("service") %></td>
                <td><%= rs.getDate("booking_date") %></td>
                <td><%= rs.getString("status") %></td>
            </tr>

            <% } } catch (Exception e) {} %>
        </table>

    </div>

</div>

</body>
</html>
