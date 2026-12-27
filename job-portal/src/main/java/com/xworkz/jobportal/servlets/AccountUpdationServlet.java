package com.xworkz.jobportal.servlets;

import com.xworkz.jobportal.dto.UserDto;
import com.xworkz.jobportal.service.UserService;
import com.xworkz.jobportal.service.impl.UserServiceImpl;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(urlPatterns = "/updateAccount",loadOnStartup = 1)
public class AccountUpdationServlet extends HttpServlet {
    UserService userService= new UserServiceImpl();
    public  AccountUpdationServlet(){
        System.out.println("constructor called");
    }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        UserDto userDto= new UserDto();
        UserService userService= new UserServiceImpl();
        userDto.setId(Integer.parseInt(req.getParameter("id")));
        userDto.setFullName(req.getParameter("fullName"));
        userDto.setEmail(req.getParameter("email"));
        userDto.setPhone(Long.parseLong(req.getParameter("phone")));
        userDto.setPassword(req.getParameter("password"));
        userDto.setRole(req.getParameter("role"));
        userDto.setQualification(req.getParameter("qualification"));
        userDto.setSkills(req.getParameter("skills"));
        userDto.setLocation(req.getParameter("location"));

        System.out.println(userDto);
        userService.updateAccount(userDto);


       ServletContext servletContext =  getServletContext();
       servletContext.setAttribute("","");
        resp.sendRedirect("getAccounts");
    }
}
