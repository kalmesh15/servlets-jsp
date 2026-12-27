package com.xworkz.jobportal.servlets;




import com.xworkz.jobportal.dto.UserDto;
import com.xworkz.jobportal.service.UserService;
import com.xworkz.jobportal.service.impl.UserServiceImpl;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;

@WebServlet(urlPatterns = "/register")
public class AccountCreationServlet extends GenericServlet {
    public AccountCreationServlet(){
        System.out.println("creation servlet");
    }



    @Override
    public void init(ServletConfig config) throws ServletException {
        System.out.println("initializing servlet object");
    }

    @Override
    public void service(ServletRequest servletRequest, ServletResponse servletResponse) throws ServletException, IOException {

        UserDto userDto= new UserDto();
        UserService userService= new UserServiceImpl();
        userDto.setFullName(servletRequest.getParameter("fullName"));
        userDto.setEmail(servletRequest.getParameter("email"));
        userDto.setPhone(Long.parseLong(servletRequest.getParameter("phone")));
        userDto.setPassword(servletRequest.getParameter("password"));
        userDto.setRole(servletRequest.getParameter("role"));
        userDto.setQualification(servletRequest.getParameter("qualification"));
        userDto.setSkills(servletRequest.getParameter("skills"));
        userDto.setLocation(servletRequest.getParameter("location"));

        userService.save(userDto);


                 servletRequest.getAttribute("");
        servletRequest.getRequestDispatcher("signup.jsp").forward(servletRequest,servletResponse);
        servletResponse.getWriter().println("successfully registered");
    }


}
