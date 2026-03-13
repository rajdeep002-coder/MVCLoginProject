<%@ page import="model.*,util.*" %>

<%

String username = request.getParameter("username");
String email = request.getParameter("email");
String password = request.getParameter("password");

User user = new User();

user.setUsername(username);
user.setEmail(email);
user.setPassword(password);

UserDAO dao = new UserDAO();

if(dao.registerUser(user)){
    response.sendRedirect("login.jsp");
}
else{
    out.println("Registration Failed");
}

%>