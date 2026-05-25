/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import dao.CustomerDAO;
import dto.Customer;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashSet;
import java.util.Set;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author LOQ
 */
@WebServlet(name = "LoginController", urlPatterns = {"/LoginController"})
public class LoginController extends HttpServlet {

    public void processRequest(HttpServletRequest request, HttpServletResponse response){
        try{
            String email=request.getParameter("txtemail");
            String password=request.getParameter("txtpassword");
            CustomerDAO d=new CustomerDAO();
            Customer cus=d.getCustomer(email, password);
            if(cus==null){
                response.getWriter().print("dang nhap that bai");
            }else{
                if(cus.isStatus()){
                    request.getSession().setAttribute("USER",cus);
                    response.sendRedirect("CustomerDashboard_page.jsp");
                }else{
                    response.getWriter().print(".........");
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold

}
