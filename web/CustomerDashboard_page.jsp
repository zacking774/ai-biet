<%-- 
    Document   : CustomerDashboard_page
    Created on : May 25, 2026, 4:11:08 PM
    Author     : LOQ
--%>

<%@page import="dto.Customer"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%
    Customer us=(Customer)session.getAttribute("USER");
    if(us==null){
        response.sendRedirect("index.html");
    }else{
    
%>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <jsp:include page="menu.jsp"/>
    </body>
</html>
<% } 
    %>
