<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/header.css">

<%
String userID = (String) session.getAttribute("sessUserID");
String name = (String) session.getAttribute("sessUserName");
String role = (String) session.getAttribute("sessUserRole");
%>

<nav class="navbar">
    <ul class="nav-left">
        <li><a href="${pageContext.request.contextPath}/assesment-ca1/index.jsp">Home</a></li>
        <li><a href="${pageContext.request.contextPath}/assesment-ca1/public/services.jsp">Services</a></li>
    </ul>

    <ul class="nav-right">
        <% if (userID == null) { %>
            <li><a href="${pageContext.request.contextPath}/assesment-ca1/public/login.jsp">Register / Login</a></li>
        <% } else { %>
            <li class="profile-item">
                <img src="${pageContext.request.contextPath}/assets/profile-icon.png" alt="Profile" class="profile-icon">
                <a href="${pageContext.request.contextPath}/profile.jsp"><%= name %></a>
            </li>
            <li><a href="${pageContext.request.contextPath}/../index.jsp">Logout</a></li>
        <% } %>

        <% if ("admin".equals(role)) { %>
            <li><a href="${pageContext.request.contextPath}/admin/dashboard.jsp">Admin Dashboard</a></li>
        <% } %>
    </ul>
</nav>

<hr>


