package com.xworkz.flightbooking.servlets;

import com.xworkz.flightbooking.constant.Gender;
import com.xworkz.flightbooking.dto.UserDto;
import com.xworkz.flightbooking.service.UserService;
import com.xworkz.flightbooking.service.impl.UserServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;

@WebServlet(urlPatterns = "/updateAccount")
public class AccountUpdationServlet extends HttpServlet {
    UserService userService= new UserServiceImpl();
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        UserDto userDto= new UserDto();
        userDto.setId(Integer.parseInt(req.getParameter("id")));
        userDto.setFullName(req.getParameter("fullName"));
        userDto.setEmail(req.getParameter("email"));
        userDto.setPhone(Long.parseLong(req.getParameter("phone")));
        userDto.setDateOfBirth(LocalDate.parse(req.getParameter("dateOfBirth")));
        userDto.setGender(Gender.valueOf(req.getParameter("gender")));
        userDto.setPassportNumber(req.getParameter("passportNumber"));
        userDto.setCity(req.getParameter("city"));

        userService.updateAccount(userDto);
        System.out.println(userDto);
        req.getRequestDispatcher("getAccounts").forward(req,resp);
    }
}
