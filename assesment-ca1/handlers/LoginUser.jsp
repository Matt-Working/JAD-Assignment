<%@ page import="java.sql.*" %>

<%
String email = request.getParameter("email");
String password = request.getParameter("password");

// Empty field check
if (email == null || password == null || email.isEmpty() || password.isEmpty()) {
    response.sendRedirect("../public/login.jsp?err=empty");
    return;
}

try {
    Class.forName("org.postgresql.Driver");

    String connURL = "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007";
    Connection conn = DriverManager.getConnection(connURL);

    String sqlStr = "SELECT * FROM users WHERE email = ? AND password = ?";
    PreparedStatement pst = conn.prepareStatement(sqlStr);
    pst.setString(1, email);
    pst.setString(2, password);

    ResultSet rs = pst.executeQuery();

    if (rs.next()) {

        session.setAttribute("sessUserID", rs.getString("email"));
        session.setAttribute("sessUserName", rs.getString("name"));
        session.setAttribute("sessUserRole", rs.getString("role"));

        response.sendRedirect("../index.jsp");
        return;
    } else {
        response.sendRedirect("../public/login.jsp?err=invalid");
    }

    conn.close();

} catch (Exception e) {
    out.println("Error: " + e);
}
%>
