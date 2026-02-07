<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="sessionCheckAdmin.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>

    <!-- Place CSS inside <head> only -->
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/adminHeader.css">
</head>

<body>

<div class="admin-header">
    <div class="logo">
        <h2>Silver Care Admin</h2>
    </div>

    <div class="admin-nav">
        <a href="adminIndex.jsp">Dashboard</a>
        <a href="memberManager.jsp">Members</a>
        <a href="<%= request.getContextPath() %>/index.jsp">public/homepage</a>
    </div>

    <div class="admin-user">
        <span>Welcome, <b><%= session.getAttribute("sessUserName") %></b></span>
        <a href="../handlers/logout.jsp" class="logout-btn">Logout</a>
    </div>
</div>

<hr class="admin-divider">
