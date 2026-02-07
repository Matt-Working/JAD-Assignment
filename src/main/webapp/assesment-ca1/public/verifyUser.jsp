<%@ page import="java.sql.*" %>
<%-- thiha 
/* 
======================================== 
Author : Thiha
Class : DIT/2A/21
Description: ST0510 Pract2 - part2
======================================== 
*/
--%>


<%

String loginid = request.getParameter("loginid");
String password = request.getParameter("password");

// Validate empty fields
if (loginid == null || password == null || loginid.isEmpty() || password.isEmpty()) {
    response.sendRedirect("login.jsp?errcode=invalidLogin");
    return;
}

try {
    Class.forName("org.postgresql.Driver");

    String connURL = "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007";
    Connection conn = DriverManager.getConnection(connURL);

    String sqlStr = "SELECT * FROM password WHERE name = ? AND password = ?";
    PreparedStatement pst = conn.prepareStatement(sqlStr);
    pst.setString(1, loginid);
    pst.setString(2, password);

    ResultSet rs = pst.executeQuery();

    if (rs.next()) {

        // Store session attributes
        session.setAttribute("sessUserID", loginid);
        session.setAttribute("sessUserRole", "member"); // change if needed

        response.sendRedirect("displayMember.jsp");
        return;

    } else {
        response.sendRedirect("login.jsp?errcode=invalidLogin");
        return;
    }

} catch (Exception e) {
    out.println("Error: " + e);
}
%>

