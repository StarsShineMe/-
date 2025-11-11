package com.example.JDBC.dao;

import com.example.JDBC.entity.registered;
import com.example.JDBC.utils.JDBCUtils;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class registeredsDao {
    // 查询全部医院挂号单信息
    public List<registered> allRegistereds() throws SQLException {
        List<registered> list = new ArrayList<registered>();
        Connection conn = JDBCUtils.getConnection();
        String sql = "select * from registereds";
        PreparedStatement ps = conn.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            int id = rs.getInt("id");
            String name = rs.getString("name");
            int age = rs.getInt("age");
            String department = rs.getString("department");
            String doctor = rs.getString("doctor");
            String phone = rs.getString("phone");
            String appointment_time = rs.getString("appointment_time");
            float fee = rs.getFloat("fee");
            list.add(new registered(id, name, age, department, doctor, phone, appointment_time, fee));
        }
        return list;
    }
    //增加新挂号单
    public void addRegistered(String name,int age,String department,String doctor,String phone,
        String appointment_time,float fee) throws SQLException {
        Connection conn = JDBCUtils.getConnection();
        String sql = "insert into registereds values(id,?,?,?,?,?,?,?)";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, name);
        ps.setInt(2, age);
        ps.setString(3, department);
        ps.setString(4, doctor);
        ps.setString(5, phone);
        ps.setString(6, appointment_time);
        ps.setFloat(7, fee);
        ps.executeUpdate();
    }
    //修改挂号单
    public void changeRegistered(int id,String name,int age,String department,String doctor,String phone,
                              String appointment_time,float fee) throws SQLException {
        Connection conn = JDBCUtils.getConnection();
        String sql = "insert into registereds values(?,?,?,?,?,?,?,?)";
        deleteRegistered(id);
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, id);
        ps.setString(2, name);
        ps.setInt(3, age);
        ps.setString(4, department);
        ps.setString(5, doctor);
        ps.setString(6, phone);
        ps.setString(7, appointment_time);
        ps.setFloat(8, fee);
        ps.executeUpdate();
    }
    public void deleteRegistered(int id) throws SQLException {
        Connection conn = JDBCUtils.getConnection();
        String sql = "delete from registereds where id = ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, id);
        ps.executeUpdate();
    }
    public registered getRegistered(int id) throws SQLException {
        Connection conn = JDBCUtils.getConnection();
        String sql = "select * from registereds where id = ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();
        registered result = null;
        if (rs.next()) {
            String name = rs.getString("name");
            int age = rs.getInt("age");
            String department = rs.getString("department");
            String doctor = rs.getString("doctor");
            String phone = rs.getString("phone");
            String appointment_time = rs.getString("appointment_time");
            float fee = rs.getFloat("fee");
            return new registered(id,name, age, department, doctor, phone, appointment_time, fee);
        }else{
            return null;
        }
    }
}
