package com.xworkz.jobportal.servlets;

import com.xworkz.jobportal.dto.UserDto;
import com.xworkz.jobportal.service.UserService;
import com.xworkz.jobportal.service.impl.UserServiceImpl;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = "/getAccounts")
public class GetAccountsServlet extends GenericServlet {
    @Override
    public void service(ServletRequest servletRequest, ServletResponse servletResponse) throws ServletException, IOException {
        UserService userService= new UserServiceImpl();
        List<UserDto> userDtos=userService.getUsers();



        servletRequest.setAttribute("dtos",userDtos);
        servletRequest.getRequestDispatcher("getAccounts.jsp").forward(servletRequest,servletResponse);



    }
}
