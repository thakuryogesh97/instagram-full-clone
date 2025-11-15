<%@ page import='java.sql.*,java.util.*' %>
<html><head><title>Feed</title><link rel="stylesheet" href="style.css"></head><body>
<div class="container">
<h2>Feed</h2>
<%
    Class.forName("org.h2.Driver");
    Connection c = DriverManager.getConnection("jdbc:h2:~/instagramdb","sa","");
    PreparedStatement ps = c.prepareStatement("SELECT username, caption, filename FROM posts ORDER BY id DESC");
    ResultSet rs = ps.executeQuery();
    while(rs.next()){
        String user = rs.getString(1);
        String caption = rs.getString(2);
        String fname = rs.getString(3);
%>
    <div class="post">
        <strong><%= user %></strong>
        <p><%= caption %></p>
        <img src="uploads/<%= fname %>" alt="post"/>
    </div>
<% } rs.close(); ps.close(); c.close(); %>
</div>
</body></html>
