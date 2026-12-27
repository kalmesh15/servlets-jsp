package com.xworkz.jobportal.servlets;

import com.xworkz.jobportal.dto.UserDto;
import com.xworkz.jobportal.service.UserService;
import com.xworkz.jobportal.service.impl.UserServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(urlPatterns = "/fetchAccount")
public class FetchAccountServlet extends HttpServlet {
    UserService userService= new UserServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        UserDto userDto = userService.fetchAccountById(Integer.parseInt(req.getParameter("id")));

           HttpSession httpSession = req.getSession();

      httpSession  .setAttribute("userDto",userDto);
      httpSession.setMaxInactiveInterval(100000);

        req.getRequestDispatcher("updateAccount.jsp").forward(req, resp);
    }
}
