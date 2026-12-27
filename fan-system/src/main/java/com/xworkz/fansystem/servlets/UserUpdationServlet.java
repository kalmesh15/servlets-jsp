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

@WebServlet(urlPatterns = "/updateUser")
public class UserUpdationServlet extends HttpServlet {
    UserService userService = new UserServiceImpl();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        UserDto userDto= new UserDto();
        userDto.setId(Integer.parseInt(req.getParameter("id")));
        userDto.setFullName(req.getParameter("fullName"));
        userDto.setEmail(req.getParameter("email"));
        userDto.setPhone(Long.parseLong(req.getParameter("phone")));
        userDto.setFanType(req.getParameter("fanType"));
        userDto.setQuantity(Integer.parseInt(req.getParameter("quantity")));
        userDto.setAddress(req.getParameter("address"));
        userDto.setCity(req.getParameter("city"));

        userService.updateUser(userDto);

        resp.sendRedirect("getAccounts");
    }
}
