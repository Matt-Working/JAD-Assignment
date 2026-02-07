<%@ page import="java.sql.*" %>
<%
    String id = request.getParameter("id");
    String name = request.getParameter("name");
    String desc = request.getParameter("description");

    try (Connection conn = DriverManager.getConnection(
            "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007");
         PreparedStatement pst = conn.prepareStatement(
             "UPDATE categories SET name = ?, description = ? WHERE id = ?")) {

        pst.setString(1, name);
        pst.setString(2, desc);
        pst.setInt(3, Integer.parseInt(id));
        pst.executeUpdate();

        response.sendRedirect("adminIndex.jsp");

    } catch (Exception e) {
        out.println("Error updating category: " + e);
    }
%>
