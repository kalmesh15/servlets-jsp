package com.xworkz.flightbooking.servlets;

import com.xworkz.flightbooking.dto.UserDto;
import com.xworkz.flightbooking.service.UserService;
import com.xworkz.flightbooking.service.impl.UserServiceImpl;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = "/getAccounts")
public class GetAccountServlet extends GenericServlet {
    @Override
    public void service(ServletRequest servletRequest, ServletResponse servletResponse) throws ServletException, IOException {
        UserService userService= new UserServiceImpl();
        List<UserDto> userDtos=userService.getUsers();


        servletRequest.setAttribute("dtos",userDtos);
        RequestDispatcher requestDispatcher= servletRequest.getRequestDispatcher("getAccounts.jsp");
        requestDispatcher.forward(servletRequest,servletResponse);



    }
}
