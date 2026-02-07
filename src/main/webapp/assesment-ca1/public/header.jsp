<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/header.css">

<%
    String userID = (String) session.getAttribute("sessUserID");
    String name   = (String) session.getAttribute("sessUserName");
    String role   = (String) session.getAttribute("sessUserRole");
%>

<nav class="navbar">
    <ul class="nav-left">
        <!-- HOME GOES THROUGH HomeServlet -->
        <li>
            <a href="${pageContext.request.contextPath}/home">Home</a>
        </li>

        <!-- SERVICES (categories.jsp) -->
        <li>
            <a href="${pageContext.request.contextPath}/assesment-ca1/public/categories.jsp">
                Services
            </a>
        </li>
    </ul>

    <ul class="nav-right">
        <%
            if (userID == null) {
        %>
            <li>
                <a href="${pageContext.request.contextPath}/assesment-ca1/public/login.jsp">
                    Register / Login
                </a>
            </li>
        <%
            } else {
        %>
            <li class="profile-item">
                <!-- this img 404 is harmless; you can fix the path later -->
                <img src="${pageContext.request.contextPath}/assesment-ca1/public/img/icon.png"
                     alt="Profile" class="profile-icon">
                <a href="${pageContext.request.contextPath}/assesment-ca1/public/profile.jsp">
                    <%= name %>
                </a>
            </li>

            <li>
                <a href="${pageContext.request.contextPath}/assesment-ca1/handlers/logout.jsp">
                    Logout
                </a>
            </li>
        <%
            }
        %>

        <%
            if ("admin".equals(role)) {
        %>
            <li>
                <a href="${pageContext.request.contextPath}/assesment-ca1/admin/adminIndex.jsp">
                    Admin Dashboard
                </a>
            </li>
        <%
            }
        %>
    </ul>
</nav>

<hr>


