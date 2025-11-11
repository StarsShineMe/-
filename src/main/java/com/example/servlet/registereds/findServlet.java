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

@WebServlet("/findServlet")
public class findServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        registeredsDao dao = new registeredsDao();
        int id = Integer.parseInt(request.getParameter("id"));
        try {
            if(dao.getRegistered(id) == null){
                request.setAttribute("information", "idNotExist");
                RequestDispatcher dispatcher = request.getRequestDispatcher("find_Information.jsp");
                dispatcher.forward(request,response);
            }else{
                request.setAttribute("information", "id:"+id+ "\n"+
                        "姓名:"+dao.getRegistered(id).getName()+ "\n" +
                        "年龄:"+dao.getRegistered(id).getAge()+ "\n"+
                        "科室:"+dao.getRegistered(id).getDepartment()+ "\n"+
                        "医生:"+dao.getRegistered(id).getDoctor()+ "\n"+
                        "电话:"+ dao.getRegistered(id).getPhone()+ "\n"+
                        "预约时间"+ dao.getRegistered(id).getAppointment_time()+ "\n"+
                        "费用:"+ dao.getRegistered(id).getFee());
                RequestDispatcher dispatchers = request.getRequestDispatcher("findResult.jsp");
                dispatchers.forward(request,response);
            }
        } catch (SQLException | ServletException e) {
            throw new RuntimeException(e);
        }
    }
}
