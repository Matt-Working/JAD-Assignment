<%@ page import="jakarta.servlet.http.*, jakarta.servlet.*" %>

<%
    // Get session without creating a new one
    HttpSession sess = request.getSession(false);

    // Not logged in redirect
    if (sess == null) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }

    // Retrieve session values
    String userEmail = (String) sess.getAttribute("sessUserID");
    String userRole  = (String) sess.getAttribute("sessUserRole");

    // Validation: must exist and must be admin
    if (userEmail == null || userRole == null || !userRole.equals("admin")) {
        response.sendRedirect(request.getContextPath() + "/assesment-ca1/index.jsp");
        return;
    }
%>
