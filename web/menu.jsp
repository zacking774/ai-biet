<%-- 
    Document   : menu
    Created on : May 25, 2026, 4:10:56 PM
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
        <ul>
            <li>welcome <% out.print(us.getFullname());  %></li>
            <li><a href="LogoutController">logout</a></li> 
            <li><a href="">manage cars</a>
                <ul>
                    <li><a href="#">add a car</a></li>
                    <li><a href="#r">update a car</a></li>
                </ul>
            </li>
            <li><a href="#">view profile</a></li>
            <li>booking history</li>
            <li>carwash history</li>
            <li>!!!!!</li>
        </ul>
    </body>
</html>
<%
    }
%>
