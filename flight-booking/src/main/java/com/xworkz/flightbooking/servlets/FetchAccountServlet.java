package com.xworkz.flightbooking.servlets;

import com.xworkz.flightbooking.dto.UserDto;
import com.xworkz.flightbooking.service.UserService;
import com.xworkz.flightbooking.service.impl.UserServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(urlPatterns = "/getUser")
public class FetchAccountServlet extends HttpServlet {
    UserService userService= new UserServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        UserDto userDto=userService.getAccountById(Integer.parseInt(req.getParameter("id")));
        req.setAttribute("userDto",userDto);
        System.out.println(userDto);

        req.getRequestDispatcher("updateAccount.jsp").forward(req,resp);
    }
}
