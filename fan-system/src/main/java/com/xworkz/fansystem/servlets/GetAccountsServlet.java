package com.xworkz.fansystem.servlets;

import com.xworkz.fansystem.dto.UserDto;
import com.xworkz.fansystem.service.UserService;
import com.xworkz.fansystem.service.impl.UserServiceImpl;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = "/getAccounts")
public class GetAccountsServlet extends GenericServlet {
    @Override
    public void service(ServletRequest servletRequest, ServletResponse servletResponse) throws ServletException, IOException {
        UserService userService= new UserServiceImpl();

        List<UserDto> userDtos = userService.getUsers();


        servletRequest.setAttribute("dtos",userDtos);
        RequestDispatcher requestDispatcher= servletRequest.getRequestDispatcher("getAccounts.jsp");
        requestDispatcher.forward(servletRequest,servletResponse);



    }
}
