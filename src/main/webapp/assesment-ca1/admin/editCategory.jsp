<%@ page import="java.sql.*" %>

<%
    String id = request.getParameter("id");
    String name = "";
    String desc = "";

    try (Connection conn = DriverManager.getConnection(
            "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007");
         PreparedStatement pst = conn.prepareStatement(
             "SELECT name, description FROM categories WHERE id = ?")) {

        pst.setInt(1, Integer.parseInt(id));
        ResultSet rs = pst.executeQuery();

        if (rs.next()) {
            name = rs.getString("name");
            desc = rs.getString("description");
        }

    } catch (Exception e) { out.println("Error: " + e); }

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        name = request.getParameter("name");
        desc = request.getParameter("description");

        try (Connection conn = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007");
             PreparedStatement pst = conn.prepareStatement(
                "UPDATE categories SET name = ?, description = ? WHERE id = ?")) {

            pst.setString(1, name);
            pst.setString(2, desc);
            pst.setInt(3, Integer.parseInt(id));
            pst.executeUpdate();

            response.sendRedirect("adminIndex.jsp");
            return;

        } catch (Exception e) { out.println("Error updating: " + e); }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Category</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/crud.css">
</head>
<body>

<a href="adminIndex.jsp" class="btn-back"> Back</a>

<div class="crud-container">

    <div class="crud-header">
        <h2>Edit Category</h2>
    </div>

    <form action="editCategory.jsp?id=<%= id %>" method="post">

        <div class="crud-body">

            <label>Category Name</label>
            <input type="text" name="name" value="<%= name %>" required>

            <label>Description</label>
            <textarea name="description" required><%= desc %></textarea>

        </div>

        <div class="crud-footer">
            <button type="submit" class="btn-save">Update</button>
            <a href="adminIndex.jsp" class="btn-cancel">Cancel</a>
        </div>

    </form>

</div>

</body>
</html>

