<%@ page import="java.sql.*" %>

<%
    String id = request.getParameter("id");

    try (Connection conn = DriverManager.getConnection(
            "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007")) {

        PreparedStatement pst = conn.prepareStatement(
                "DELETE FROM categories WHERE id=?");
        pst.setInt(1, Integer.parseInt(id));
        pst.executeUpdate();

    } catch (Exception e) {
        out.println("Error deleting: " + e);
    }

    response.sendRedirect("adminIndex.jsp");
%>
