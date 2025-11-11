package com.example.servlet.registereds;

import com.example.JDBC.dao.registeredsDao;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/changeServlet")
public class changeServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        // 设置请求编码为UTF-8
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        registeredsDao dao = new registeredsDao();
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        int age = Integer.parseInt(request.getParameter("age"));
        String department = request.getParameter("department");
        String doctor = request.getParameter("doctor");
        String phone = request.getParameter("phone");
        String appointment_time = request.getParameter("appointment_time");
        float fee = Float.parseFloat((request.getParameter("fee")));
        try {
            if(dao.getRegistered(id) == null){
                request.setAttribute("information", "idNotExist");
                RequestDispatcher dispatcher = request.getRequestDispatcher("change_Information.jsp");
                dispatcher.forward(request,response);
            }else {
                dao.changeRegistered(id,name,age,department,doctor,phone,appointment_time,fee);
                response.sendRedirect("success.jsp");
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }
}
