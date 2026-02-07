<%@ page import="java.sql.*" %>
<%
    String id = request.getParameter("id");
    String categoryId = request.getParameter("category_id");
    String name = request.getParameter("name");
    String description = request.getParameter("description");

    try (Connection conn = DriverManager.getConnection(
            "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007");
         PreparedStatement pst = conn.prepareStatement(
            "UPDATE services SET category_id = ?, name = ?, description = ? WHERE id = ?")) {

        pst.setInt(1, Integer.parseInt(categoryId));
        pst.setString(2, name);
        pst.setString(3, description);
        pst.setInt(4, Integer.parseInt(id));

        pst.executeUpdate();
        response.sendRedirect("adminIndex.jsp");

    } catch (Exception e) {
        out.println("Error updating service: " + e);
    }
%>
