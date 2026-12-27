package com.xworkz.fansystem.servlets;

import com.xworkz.fansystem.dto.UserDto;
import com.xworkz.fansystem.service.UserService;
import com.xworkz.fansystem.service.impl.UserServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(urlPatterns = "/fetchAccount")
public class FetchAccountServlet extends HttpServlet {
    UserService userService = new UserServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        UserDto userDto= userService.fetchUserById(Integer.parseInt(req.getParameter("id")));
        req.setAttribute("userDto",userDto);

        req.getRequestDispatcher("UpdateAccount.jsp").forward(req,resp);
    }
}
