package com.xworkz.flightbooking.servlets;

import com.xworkz.flightbooking.service.UserService;
import com.xworkz.flightbooking.service.impl.UserServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(urlPatterns = "/delete")
public class AccountDeletionServlet extends HttpServlet {
    UserService userService= new UserServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        userService.deleteUserById(Integer.parseInt(req.getParameter("id")));

        req.getRequestDispatcher("getAccounts").forward(req,resp);
    }
}
