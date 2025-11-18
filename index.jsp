<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Home - Elderly Care</title>

    <!-- Page-specific CSS -->
    <link rel="stylesheet" href="css/index.css">
</head>

<body>

    <!-- Header -->
    <jsp:include page="public/header.jsp" />

    <!-- Main Hero -->
    <div class="home-hero">
        <img src="images/home-banner.jpg" alt="Elderly Care Banner" class="hero-img">
    </div>

    <!-- Homepage Content Sections -->
    <div class="sections">

        <div class="section-card">
            <h3>Specialized Support</h3>
            <p>Memory care, dementia assistance, and personalized care routines.</p>
        </div>

        <div class="section-card">
            <h3>Wellness Services</h3>
            <p>Exercises, companionship, check-ins — promoting wellbeing every day.</p>
        </div>

    </div>

    <!-- Footer -->
    <jsp:include page="public/footer.jsp" />

</body>

</html>

