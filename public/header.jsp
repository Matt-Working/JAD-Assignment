
<nav>
    <ul>
        <li><a href="index.jsp">Home</a></li>
        <li><a href="services.jsp">Services</a></li>
        <li><a href="register.jsp">Register</a></li>

        <!-- checckinggg for profile -->
        <%
            if (session.getAttribute("client") != null) {
        %>
            <li><a href="profile.jsp">My Profile</a></li>
            <li><a href="logout.jsp">Logout</a></li>
        <% } %>

        <!-- checking for admin -->
        <%
            if (session.getAttribute("admin") != null) {
        %>
            <li><a href="admin/dashboard.jsp">Admin Dashboard</a></li>
        <% } %>
    </ul>
</nav>
<hr>