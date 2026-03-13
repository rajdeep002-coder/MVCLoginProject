<html>
<body>

<h2>Welcome</h2>

<%
String user = (String)session.getAttribute("username");
out.println("Hello " + user);
%>

<br><br>

<a href="logout.jsp">Logout</a>

</body>
</html>