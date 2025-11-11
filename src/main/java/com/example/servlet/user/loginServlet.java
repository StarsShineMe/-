package com.example.servlet.user;

import com.example.JDBC.dao.userDao;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;

@WebServlet("/loginServlet")
public class loginServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        PrintWriter out = response.getWriter();
        out.println("不支持doGet方式");
    }
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String username  = request.getParameter("username");
        String password = request.getParameter("password");
        System.out.println("LSusename:"+username);
        System.out.println("LSassword:"+password);
        userDao userDao = new userDao();
        try {
            if(userDao.findUserByUserName(username) != null
                    &&userDao.findUserByUserName(username).getPassword().equals(password)){
                response.sendRedirect("home.jsp");
            }else{
                request.setAttribute("information", "userOrPasswordError");
                // 转发到 login.jsp 页面
                RequestDispatcher dispatcher = request.getRequestDispatcher("login.jsp");
                dispatcher.forward(request,response);
            }
        } catch (SQLException | ServletException e) {
            throw new RuntimeException(e);
        }
    }
}
