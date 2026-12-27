package com.xworkz.fansystem.servlets;


import com.xworkz.fansystem.dto.UserDto;
import com.xworkz.fansystem.service.UserService;
import com.xworkz.fansystem.service.impl.UserServiceImpl;

import javax.servlet.GenericServlet;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.time.LocalDate;

@WebServlet(urlPatterns = "/register")
public class AccountCreationServlet extends GenericServlet {
    @Override
    public void service(ServletRequest servletRequest, ServletResponse servletResponse) throws ServletException, IOException {

        UserService userService= new UserServiceImpl();
        UserDto userDto= new UserDto();
        userDto.setFullName(servletRequest.getParameter("fullName"));
        userDto.setEmail(servletRequest.getParameter("email"));
        userDto.setPhone(Long.parseLong(servletRequest.getParameter("phone")));
        userDto.setPassword(servletRequest.getParameter("password"));
        userDto.setFanType(servletRequest.getParameter("fanType"));
        userDto.setQuantity(Integer.parseInt(servletRequest.getParameter("quantity")));
        userDto.setAddress(servletRequest.getParameter("address"));
        userDto.setCity(servletRequest.getParameter("city"));

        userService.save(userDto);

        servletRequest.getRequestDispatcher("getAccounts").forward(servletRequest,servletResponse);
        servletResponse.getWriter().println("successfully registered");
    }
}
