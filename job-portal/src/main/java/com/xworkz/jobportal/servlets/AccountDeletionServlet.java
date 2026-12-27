package com.xworkz.jobportal.servlets;

import com.xworkz.jobportal.service.UserService;
import com.xworkz.jobportal.service.impl.UserServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
@WebServlet(urlPatterns ="/delete")
public class AccountDeletionServlet extends HttpServlet {
    UserService userService= new UserServiceImpl();
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String id=req.getParameter("id");

        userService.deleteUserById(Integer.parseInt(id));

       /* resp.sendRedirect("getAccounts.jsp");*/

        req.getRequestDispatcher("getAccounts").forward(req,resp);
    }
}
