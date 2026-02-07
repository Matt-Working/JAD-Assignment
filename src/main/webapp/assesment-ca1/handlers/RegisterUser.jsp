<%@ page import="java.sql.*" %>

<%
String name = request.getParameter("name");
String email = request.getParameter("email");
String password = request.getParameter("password");

if (name == null || email == null || password == null ||
    name.isEmpty() || email.isEmpty() || password.isEmpty()) {

    response.sendRedirect("../public/login.jsp?err=empty");
    return;
}

try {
    Class.forName("org.postgresql.Driver");

    String connURL = "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007";
    Connection conn = DriverManager.getConnection(connURL);

    // Check if email exists
    String checkSQL = "SELECT * FROM users WHERE email = ?";
    PreparedStatement checkPst = conn.prepareStatement(checkSQL);
    checkPst.setString(1, email);
    ResultSet checkRs = checkPst.executeQuery();

    if (checkRs.next()) {
        response.sendRedirect("../public/login.jsp?err=exists");
        return;
    }

    // Insert new user
    String insertSQL = "INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, 'member')";
    PreparedStatement ins = conn.prepareStatement(insertSQL);
    ins.setString(1, name);
    ins.setString(2, email);
    ins.setString(3, password);

    ins.executeUpdate();

    response.sendRedirect("../public/login.jsp?success=registered");
    conn.close();

} catch (Exception e) {
    out.println("Error: " + e);
}
%>
