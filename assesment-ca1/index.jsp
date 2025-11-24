<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Home - Elderly Care</title>

    <!-- Page-specific CSS -->
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/index.css">
</head>

<body>

    <!-- Header -->
    <jsp:include page="public/header.jsp" />

    <!-- Main Hero -->
    <div class="home-hero">
        <img src="data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD..." 
             alt="Elderly Care Banner" class="hero-img">
        <div class="hero-text">
            <h1>Welcome to Silver Care Services</h1>
            <p>Your trusted partner in compassionate elderly care, offering a safe and nurturing environment tailored to the unique needs of every individual.</p>
        </div>
    </div>

    <!-- Homepage Content Sections -->
    <div class="sections">

        <div class="section-card">
            <h3>Our Mission</h3>
            <p>At Silver Care Services, we strive to provide dignity, comfort, and companionship for every resident. Our team of trained professionals ensures that seniors receive attentive care in a warm and supportive setting. Whether it’s maintaining daily routines or providing emotional support, we focus on holistic wellbeing.</p>
        </div>

        <div class="section-card">
            <h3>About Us</h3>
            <p>Founded on the principles of empathy and respect, Silver Care Services offers a comprehensive approach to elderly care. From personalized wellness programs to engaging social activities, we create an environment that encourages independence, mental stimulation, and emotional connection. Learn more about our philosophy and care standards by visiting our <a href="about.jsp">About Page</a>.</p>
        </div>

        <div class="section-card">
            <h3>Care Services</h3>
            <p>We provide a variety of services to support seniors in their daily lives, including memory care, mobility assistance, and general health monitoring. To explore our full range of specialized care programs, please visit our dedicated <a href="services.jsp">Services Page</a>. Each program is tailored to the individual, ensuring comfort and safety at every step.</p>
        </div>

        <div class="section-card">
            <h3>Why Choose Us</h3>
            <p>Choosing the right care provider is essential. Silver Care Services combines experienced staff, state-of-the-art facilities, and a family-like environment to create a place where seniors can thrive. Our commitment to excellence and attention to detail make us a leader in the elderly care community.</p>
        </div>

    </div>

    <!-- Categories Section -->
 <!-- Categories Section -->
<div class="categories">
    <h2>Explore Our Categories</h2>

    <div class="category-cards">

        <%
            try {
                Class.forName("org.postgresql.Driver");
                String connURL = "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007";
                Connection conn = DriverManager.getConnection(connURL);

                String sqlStr = "SELECT id, name, description FROM categories ORDER BY id";
                PreparedStatement pst = conn.prepareStatement(sqlStr);
                ResultSet rs = pst.executeQuery();

                while (rs.next()) {
                    String catId = rs.getString("id");
                    String catName = rs.getString("name");
                    String catDesc = rs.getString("description");
        %>

        <!-- Category Card (Generated from DB) -->
        <div class="category-card">
            <h3><%= catName %></h3>
            <p><%= catDesc %></p>
            <a href="services.jsp?category=<%= catId %>">Learn More</a>
        </div>

        <%
                }

                conn.close();
            } catch (Exception e) {
                out.println("<p>Error loading categories: " + e + "</p>");
            }
        %>

    </div>
</div>
 

    <!-- Footer -->
    <jsp:include page="public/footer.jsp" />

</body>

</html>


