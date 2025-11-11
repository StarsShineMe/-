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

@WebServlet("/deleteReServlet")
public class deleteReServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        registeredsDao dao = new registeredsDao();
        int id = Integer.parseInt(request.getParameter("id"));
        try {
            if(dao.getRegistered(id) == null){
                request.setAttribute("information", "idNotExist");
                RequestDispatcher dispatcher = request.getRequestDispatcher("delete_Information.jsp");
                dispatcher.forward(request,response);
            }else{
                dao.deleteRegistered(id);
                response.sendRedirect("successRe.jsp");
            }
        } catch (SQLException | ServletException e) {
            throw new RuntimeException(e);
        }
    }
}
