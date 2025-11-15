<%@ page session="true" %>
<html>
<head>
    <title>Instagram Clone</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<div class="nav">
    <h2>InstaClone</h2>
    <div class="nav-right">
    <% if (session.getAttribute("user") == null) { %>
        <a href="login.jsp">Login</a> | <a href="register.jsp">Register</a>
    <% } else { %>
        <span>Welcome, <%= session.getAttribute("user") %></span> | <a href="feed">Feed</a> | <a href="upload.jsp">Upload</a> | <a href="logout.jsp">Logout</a>
    <% } %>
    </div>
</div>

<div class="hero">
    <h1>Welcome to InstaClone</h1>
    <p>Beautiful UI, photo feed, likes and comments (demo)</p>
    <a class="btn" href="feed">View Feed</a>
</div>
</body>
</html>
