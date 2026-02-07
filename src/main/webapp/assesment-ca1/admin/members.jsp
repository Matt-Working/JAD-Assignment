<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ include file="sessionCheckAdmin.jsp" %>


<!DOCTYPE html>
<html>
<head>
    <title>Admin - Member Management</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/memberadmin.css">
</head>
<body>

<jsp:include page="../public/header.jsp" />

<h2 style="text-align:center;">Member Management</h2>

<div class="admin-container">

    <!-- 🔍 SEARCH BAR -->
    <form method="get" class="search-bar">
        <input type="text" name="q" placeholder="Search by ID, Name, Email or Role"
               value="<%= request.getParameter("q") != null ? request.getParameter("q") : "" %>">
        <button type="submit">Search</button>
    </form>

    <!-- ➕ ADD MEMBER FORM -->
    <h3>Add New Member</h3>
    <form method="post">
        <input type="hidden" name="action" value="add">

        <div class="form-box">
            <label>Name:</label>
            <input type="text" name="name" required>

            <label>Email:</label>
            <input type="email" name="email" required>

            <label>Password:</label>
            <input type="text" name="password" required>

            <label>Role:</label>
            <select name="role">
                <option value="member">member</option>
                <option value="client">client</option>
                <option value="caregiver">caregiver</option>
                <option value="admin">admin</option>
            </select>

            <button type="submit" class="add-btn">Add Member</button>
        </div>
    </form>

    <hr>

    <!-- 📋 MEMBER LIST TABLE -->
    <h3>All Members</h3>

    <table class="admin-table">
        <tr>
            <th>ID</th><th>Name</th><th>Email</th><th>Role</th><th>Actions</th>
        </tr>

<%
    String q = request.getParameter("q");
    int editId = request.getParameter("edit") != null ? Integer.parseInt(request.getParameter("edit")) : -1;

    try {
        Class.forName("org.postgresql.Driver");
        Connection conn = DriverManager.getConnection(
            "jdbc:postgresql://localhost:5432/jspg", "postgres", "152007"
        );

        // PROCESS CRUD ACTIONS
        if ("post".equalsIgnoreCase(request.getMethod())) {
            String action = request.getParameter("action");

            if ("add".equals(action)) {
                String sql = "INSERT INTO users(name, email, password, role) VALUES (?, ?, ?, ?)";
                PreparedStatement pst = conn.prepareStatement(sql);
                pst.setString(1, request.getParameter("name"));
                pst.setString(2, request.getParameter("email"));
                pst.setString(3, request.getParameter("password"));
                pst.setString(4, request.getParameter("role"));
                pst.executeUpdate();
            }

            if ("update".equals(action)) {
                String sql = "UPDATE users SET name=?, email=?, password=?, role=? WHERE id=?";
                PreparedStatement pst = conn.prepareStatement(sql);
                pst.setString(1, request.getParameter("name"));
                pst.setString(2, request.getParameter("email"));
                pst.setString(3, request.getParameter("password"));
                pst.setString(4, request.getParameter("role"));
                pst.setInt(5, Integer.parseInt(request.getParameter("id")));
                pst.executeUpdate();
            }

            if ("delete".equals(action)) {
                String sql = "DELETE FROM users WHERE id=?";
                PreparedStatement pst = conn.prepareStatement(sql);
                pst.setInt(1, Integer.parseInt(request.getParameter("id")));
                pst.executeUpdate();
            }

            // Refresh page without POST resubmit
            response.sendRedirect("members.jsp");
        }

        // BUILD SQL WITH SEARCH
        String sql = "SELECT * FROM users";
        if (q != null && !q.trim().isEmpty()) {
            sql += " WHERE CAST(id AS TEXT) LIKE ? OR LOWER(name) LIKE ? OR LOWER(email) LIKE ? OR LOWER(role) LIKE ?";
        }
        sql += " ORDER BY id";

        PreparedStatement pst = conn.prepareStatement(sql);

        if (q != null && !q.trim().isEmpty()) {
            String search = "%" + q.toLowerCase() + "%";
            pst.setString(1, search);
            pst.setString(2, search);
            pst.setString(3, search);
            pst.setString(4, search);
        }

        ResultSet rs = pst.executeQuery();

        while (rs.next()) {
            int id = rs.getInt("id");
            String name = rs.getString("name");
            String email = rs.getString("email");
            String password = rs.getString("password");
            String role = rs.getString("role");

            if (id == editId) {
%>

        <!-- ✏️ Inline Edit Row -->
        <tr>
            <form method="post">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="id" value="<%= id %>">

                <td><%= id %></td>
                <td><input type="text" name="name" value="<%= name %>" required></td>
                <td><input type="email" name="email" value="<%= email %>" required></td>
                <td>
                    <select name="role">
                        <option value="member" <%= role.equals("member") ? "selected" : "" %>>member</option>
                        <option value="client" <%= role.equals("client") ? "selected" : "" %>>client</option>
                        <option value="caregiver" <%= role.equals("caregiver") ? "selected" : "" %>>caregiver</option>
                        <option value="admin" <%= role.equals("admin") ? "selected" : "" %>>admin</option>
                    </select>
                </td>
                <td>
                    <button type="submit" class="edit-btn">Save</button>
                    <a href="members.jsp" class="delete-btn">Cancel</a>
                </td>
            </form>
        </tr>

<%
            } else {
%>

        <!-- NORMAL DATA ROW -->
        <tr>
            <td><%= id %></td>
            <td><%= name %></td>
            <td><%= email %></td>
            <td><%= role %></td>
            <td>
                <a href="members.jsp?edit=<%= id %>" class="edit-btn">Edit</a>

                <form action="members.jsp" method="post" style="display:inline;">
                    <input type="hidden" name="action" value="delete">
                    <input type="hidden" name="id" value="<%= id %>">
                    <button type="submit" class="delete-btn"
                            onclick="return confirm('Delete this member?')">Delete</button>
                </form>
            </td>
        </tr>

<%
            }
        }

        conn.close();
    } catch (Exception e) {
        out.println("<p>Error: " + e + "</p>");
    }
%>

    </table>
</div>

</body>
</html>
