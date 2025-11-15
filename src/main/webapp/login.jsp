<html><head><title>Login</title></head><body>
<h2>Login</h2>
<form action="auth" method="post">
    <input type="hidden" name="action" value="login"/>
    Username: <input type="text" name="username"/><br/>
    Password: <input type="password" name="password"/><br/>
    <button type="submit">Login</button>
</form>
<a href="register.jsp">Register</a>
</body></html>