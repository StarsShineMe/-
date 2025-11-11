package com.example.JDBC.dao;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import com.example.JDBC.utils.JDBCUtils;
import com.example.JDBC.entity.user;

public class userDao {
    // 增加用户
    public void adduser(String newUserName,String newPassword) throws SQLException {
        Connection conn =JDBCUtils.getConnection();
        String sql = "INSERT INTO users (username, password) VALUES (?, ?)";
        PreparedStatement ps = conn.prepareStatement(sql);
        // 设置用户名和密码
        ps.setString(1, newUserName);  // 设置第一个参数（用户名）
        ps.setString(2, newPassword);  // 设置第二个参数（密码）
        ps.executeUpdate();
    }
    // 删除用户
    public void deleteUser(String userName) throws SQLException {
        Connection conn = JDBCUtils.getConnection();
        String sql = "DELETE FROM users WHERE username = ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, userName);
        ps.executeUpdate();
    }
    // 查询信息通过用户
    public user findUserByUserName(String userName) throws SQLException {
        Connection conn = JDBCUtils.getConnection();
        String sql = "SELECT username, password FROM users WHERE username = ?";
        // 使用 PreparedStatement 设置参数
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, userName);  // 设置查询的用户名参数
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            // 获取数据库中查询到的用户名和密码
            String username = rs.getString("username");
            String password = rs.getString("password");
            // 可以进一步处理密码
            return new user(username,password);
        } else {
            return null;
        }
    }
}