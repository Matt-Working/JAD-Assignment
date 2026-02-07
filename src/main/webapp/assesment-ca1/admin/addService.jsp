<%@ page import="java.sql.*" %>

<%
    if ("POST".equalsIgnoreCase(request.getMethod())) {

        String category = request.getParameter("category");
        String name = request.getParameter("name");
        String desc = request.getParameter("description");
        String price = request.getParameter("price");

        try (Connection conn = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007");
             PreparedStatement pst = conn.prepareStatement(
                     "INSERT INTO services (category_id, name, description, price) VALUES (?, ?, ?, ?)")) {

            pst.setInt(1, Integer.parseInt(category));
            pst.setString(2, name);
            pst.setString(3, desc);
            pst.setDouble(4, Double.parseDouble(price));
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
    <title>Add Service</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/crud.css">
</head>
<body>

<a class="btn-back" href="adminIndex.jsp"> Back</a>

<div class="crud-container">
    <h2>Add Service</h2>

    <form method="post" class="crud-form">

        <label>Category</label>
        <select name="category" required>
            <%
                try (Connection conn = DriverManager.getConnection(
                        "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007");
                     PreparedStatement pst = conn.prepareStatement("SELECT id, name FROM categories");
                     ResultSet rs = pst.executeQuery()) {

                    while (rs.next()) {
            %>
            <option value="<%= rs.getInt("id") %>"><%= rs.getString("name") %></option>
            <% }} catch (Exception e) {} %>
        </select>

        <label>Name</label>
        <input type="text" name="name" required>

        <label>Description</label>
        <textarea name="description" required></textarea>

        <label>Price</label>
        <input type="number" step="0.01" name="price" required>

        <button class="btn-save">Save</button>
        <a href="adminIndex.jsp" class="btn-cancel">Cancel</a>
    </form>
</div>

</body>
</html>
