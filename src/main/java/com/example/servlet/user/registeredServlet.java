package com.example.servlet.user;

import com.example.JDBC.dao.userDao;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

@WebServlet("/registeredServlet")
public class registeredServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String newUserName = request.getParameter("newUserName");
        String newPassword = request.getParameter("newPassword");
        userDao userDao = new userDao();
        try {
            if(userDao.findUserByUserName(newUserName) == null){
                userDao.adduser(newUserName, newPassword);
                request.setAttribute("information", null);
                RequestDispatcher dispatcher = request.getRequestDispatcher("login.jsp");
                dispatcher.forward(request,response);
            }else{
                if(userDao.findUserByUserName(newUserName) != null){
                    request.setAttribute("information", "userExist");
                    RequestDispatcher dispatcher = request.getRequestDispatcher("registered.jsp");
                    dispatcher.forward(request,response);
                }
            }
        } catch (SQLException | ServletException e) {
            throw new RuntimeException(e);
        }
    }
}
