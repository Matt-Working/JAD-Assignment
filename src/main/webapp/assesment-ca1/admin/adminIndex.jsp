<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Home - Silver Care Services</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/admin.css">
    <%@ include file="adminHeader.jsp" %>
</head>
<body>



<!-- HERO SECTION -->
<div class="admin-hero">
    <div class="hero-text">
        <h1>Admin Control Panel</h1>
        <p>Manage categories, services, and website content.</p>
    </div>
</div>

<!-- CATEGORY MANAGEMENT -->
<section class="admin-section">
    <h2>Manage Categories</h2>
    <a href="addCategory.jsp" class="btn-add">+ Add New Category</a>

    <div class="category-table">
        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Description</th>
                <th style="width:180px;">Actions</th>
            </tr>
            <%
                try (Connection conn = DriverManager.getConnection(
                        "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007");
                     PreparedStatement pst = conn.prepareStatement("SELECT id, name, description FROM categories ORDER BY id");
                     ResultSet rs = pst.executeQuery()) {

                    while (rs.next()) {
                        String cid = rs.getString("id");
            %>
            <tr>
                <td><%= cid %></td>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("description") %></td>
                <td>
                    <a href="editCategory.jsp?id=<%= cid %>" class="btn-edit">Edit</a>
                    <a href="deleteCategory.jsp?id=<%= cid %>" class="btn-delete"
                       onclick="return confirm('Delete this category?')">Delete</a>
                </td>
            </tr>
            <%
                    }
                } catch (Exception e) {
                    out.println("<tr><td colspan='4'>Error: " + e + "</td></tr>");
                }
            %>
        </table>
    </div>
</section>

<!-- SERVICE MANAGEMENT -->
<section class="admin-section">
    <h2>Manage Services</h2>
    <a href="addService.jsp" class="btn-add">+ Add New Service</a>

    <div class="category-table">
        <table>
            <tr>
                <th>ID</th>
                <th>Category</th>
                <th>Service Name</th>
                <th>Description</th>
                <th style="width:180px;">Actions</th>
            </tr>
            <%
                try (Connection conn = DriverManager.getConnection(
                        "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007");
                     PreparedStatement pst = conn.prepareStatement(
                        "SELECT s.id, c.name AS category, s.name AS service, s.description " +
                        "FROM services s JOIN categories c ON s.category_id = c.id ORDER BY s.id");
                     ResultSet rs = pst.executeQuery()) {

                    while (rs.next()) {
            %>
            <tr>
                <td><%= rs.getString("id") %></td>
                <td><%= rs.getString("category") %></td>
                <td><%= rs.getString("service") %></td>
                <td><%= rs.getString("description") %></td>
                <td>
                    <a href="editService.jsp?id=<%= rs.getString("id") %>" class="btn-edit">Edit</a>
                    <a href="deleteService.jsp?id=<%= rs.getString("id") %>" class="btn-delete"
                       onclick="return confirm('Delete this service?')">Delete</a>
                </td>
            </tr>
            <%
                    }
                } catch (Exception e) {
                    out.println("<tr><td colspan='5'>Error: " + e + "</td></tr>");
                }
            %>
        </table>
    </div>
</section>

</body>
</html>

