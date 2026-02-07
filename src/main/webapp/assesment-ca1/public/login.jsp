<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Authentication</title>

    <style>
        * { margin:0; padding:0; box-sizing:border-box; font-family:"Segoe UI",sans-serif; }
        body {
            background:#f2f2f2;
            height:100vh;
            display:flex;
            justify-content:center;
            align-items:center;
        }
        .auth-card {
            width:420px;
            background:#fff;
            padding:35px 45px;
            border-radius:18px;
            box-shadow:0 5px 20px rgba(0,0,0,0.1);
        }
        h2 { text-align:center; margin-bottom:25px; }
        .tabs { display:flex; margin-bottom:25px; }
        .tab {
            width:50%; padding:12px; background:#eee; text-align:center;
            cursor:pointer; border-radius:10px; font-weight:600;
        }
        .tab.active { background:#222; color:#fff; }
        .form { display:none; }
        .form.active { display:block; }
        .form-group { margin-bottom:18px; }
        label { display:block; margin-bottom:6px; font-weight:600; }
        input {
            width:100%; padding:12px; border-radius:10px; border:1px solid #ccc;
        }
        button {
            width:100%; padding:12px; background:#222; color:#fff;
            border:none; border-radius:10px; cursor:pointer; font-size:15px;
            margin-top:5px;
        }
        button:hover { background:#000; }
        .error-msg {
            background:#ffe6e6; color:red; padding:10px;
            border-radius:8px; margin-bottom:15px;
            border:1px solid red; text-align:center;
        }
        .info-msg { color:green; font-weight:bold; margin-bottom:10px; text-align:center; }
    </style>
</head>
<body>

<div class="auth-card">
    <h2>Welcome</h2>

    <div class="tabs">
        <div class="tab active" id="loginTab">Login</div>
        <div class="tab" id="registerTab">Register</div>
    </div>

    <!-- LOGIN FORM -->
    <form id="loginForm" class="form active"
          action="${pageContext.request.contextPath}/LoginUser" method="post">

        <% String err = request.getParameter("err"); %>
        <% if ("empty".equals(err)) { %>
            <div class="error-msg">⚠️ Please fill in both email and password.</div>
        <% } else if ("invalid".equals(err)) { %>
            <div class="error-msg">❌ Invalid email or password. Try again.</div>
        <% } %>

        <% if ("loggedout".equals(request.getParameter("msg"))) { %>
            <div class="info-msg">You have logged out successfully.</div>
        <% } else if ("loginrequired".equals(request.getParameter("msg"))) { %>
            <div class="error-msg">You must login to continue.</div>
        <% } %>

        <div class="form-group">
            <label>Email</label>
            <input type="email" name="email" required placeholder="Enter email">
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" required placeholder="Enter password">
        </div>

        <button type="submit">Login</button>
    </form>

    <!-- REGISTER FORM -->
    <form id="registerForm" class="form"
          action="${pageContext.request.contextPath}/assesment-ca1/handlers/RegisterUser.jsp"
          method="post">

        <div class="form-group">
            <label>Name</label>
            <input type="text" name="name" required placeholder="Your name">
        </div>

        <div class="form-group">
            <label>Email</label>
            <input type="email" name="email" required placeholder="Enter email">
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" required placeholder="Create password">
        </div>

        <button type="submit">Register</button>
    </form>
</div>

<script>
    const loginTab = document.getElementById("loginTab");
    const registerTab = document.getElementById("registerTab");
    const loginForm = document.getElementById("loginForm");
    const registerForm = document.getElementById("registerForm");

    loginTab.onclick = () => {
        loginTab.classList.add("active");
        registerTab.classList.remove("active");
        loginForm.classList.add("active");
        registerForm.classList.remove("active");
    };

    registerTab.onclick = () => {
        registerTab.classList.add("active");
        loginTab.classList.remove("active");
        registerForm.classList.add("active");
        loginForm.classList.remove("active");
    };
</script>

</body>
</html>
