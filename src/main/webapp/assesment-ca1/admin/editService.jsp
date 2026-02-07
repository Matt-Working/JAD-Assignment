<%@ page import="java.sql.*" %>

<%
    String id = request.getParameter("id");
    String categoryId = "", name = "", desc = "", price = "";

    try (Connection conn = DriverManager.getConnection(
            "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007");
         PreparedStatement pst = conn.prepareStatement(
            "SELECT category_id, name, description, price FROM services WHERE id = ?")) {

        pst.setInt(1, Integer.parseInt(id));
        ResultSet rs = pst.executeQuery();

        if (rs.next()) {
            categoryId = rs.getString("category_id");
            name = rs.getString("name");
            desc = rs.getString("description");
            price = rs.getString("price");
        }

    } catch (Exception e) { out.println(e); }

    if ("POST".equalsIgnoreCase(request.getMethod())) {

        categoryId = request.getParameter("category_id");
        name = request.getParameter("name");
        desc = request.getParameter("description");
        price = request.getParameter("price");

        try (Connection conn = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007");
             PreparedStatement pst = conn.prepareStatement(
                "UPDATE services SET category_id=?, name=?, description=?, price=? WHERE id=?")) {

            pst.setInt(1, Integer.parseInt(categoryId));
            pst.setString(2, name);
            pst.setString(3, desc);
            pst.setBigDecimal(4, new java.math.BigDecimal(price));
            pst.setInt(5, Integer.parseInt(id));
            pst.executeUpdate();

            response.sendRedirect("adminIndex.jsp");
            return;

        } catch (Exception e) { out.println(e); }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Service</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/crud.css">
</head>
<body>

<a href="adminIndex.jsp" class="btn-back">Back</a>

<div class="crud-container">

    <div class="crud-header">
        <h2>Edit Service</h2>
    </div>

    <form action="editService.jsp?id=<%= id %>" method="post">

        <div class="crud-body">

            <label>Category</label>
            <select name="category_id">
                <%
                    try (Connection conn = DriverManager.getConnection(
                            "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007");
                         PreparedStatement pst = conn.prepareStatement("SELECT id, name FROM categories")) {
                        ResultSet crs = pst.executeQuery();
                        while (crs.next()) {
                            String cid = crs.getString("id");
                %>
                    <option value="<%= cid %>" <%= cid.equals(categoryId) ? "selected" : "" %>>
                        <%= crs.getString("name") %>
                    </option>
                <%
                        }
                    }
                %>
            </select>

            <label>Service Name</label>
            <input type="text" name="name" value="<%= name %>" required>

            <label>Description</label>
            <textarea name="description" required><%= desc %></textarea>

            <label>Price ($)</label>
            <input type="number" name="price" value="<%= price %>" step="0.01" required>

        </div>

        <div class="crud-footer">
            <button type="submit" class="btn-save">Update</button>
            <a href="adminIndex.jsp" class="btn-cancel">Cancel</a>
        </div>

    </form>

</div>

</body>
</html>
