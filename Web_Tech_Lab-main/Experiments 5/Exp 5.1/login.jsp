<%@ page import="javax.io.*"%> 
<%@ page import="javax.servlet.*"%> 
<%@ page import="javax.servlet.http.*"%>
<%@ page import="javax.servlet.jsp.*"%> 
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head><title>Login Result</title></head>
<body>
    User Name is: <%= request.getParameter("username") %><br>
    Password is: <%= request.getParameter("password") %>
</body>
</html>
