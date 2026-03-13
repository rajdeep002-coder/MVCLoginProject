<%@ page import="model.*,util.*" %>

<%

String username = request.getParameter("username");
String password = request.getParameter("password");

UserDAO dao = new UserDAO();

if(dao.loginUser(username,password)){

    session.setAttribute("username",username);
    response.sendRedirect("home.jsp");

}
else{

    out.println("Invalid Login");

}

%>