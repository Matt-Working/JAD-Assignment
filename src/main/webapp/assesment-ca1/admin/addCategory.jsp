<%@ page import="java.sql.*" %>

<%
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String name = request.getParameter("name");
        String desc = request.getParameter("description");

        try (Connection conn = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007");
             PreparedStatement pst = conn.prepareStatement(
                     "INSERT INTO categories (name, description) VALUES (?, ?)")) {

            pst.setString(1, name);
            pst.setString(2, desc);
            pst.executeUpdate();

            response.sendRedirect("adminIndex.jsp");
            return;

        } catch (Exception e) {
            out.println("<p>Error: " + e + "</p>");
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Add Category</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/crud.css">
</head>
<body>

<a class="btn-back" href="adminIndex.jsp"> Back</a>

<div class="crud-container">
    <h2>Add Category</h2>

    <form method="post" class="crud-form">
        <label>Name</label>
        <input type="text" name="name" required>

        <label>Description</label>
        <textarea name="description" required></textarea>

        <button class="btn-save">Save</button>
        <a href="adminIndex.jsp" class="btn-cancel">Cancel</a>
    </form>
</div>

</body>
</html>
