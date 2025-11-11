package com.example.JDBC.utils;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class JDBCUtils {
    // 私有构造函数，防止外部实例化
    private JDBCUtils() {}
    // 获取数据库连接
    public static Connection getConnection() throws SQLException {
        Connection conn = null;
        try {
            // 加载数据库驱动
            Class.forName("com.mysql.cj.jdbc.Driver");



        } catch (ClassNotFoundException cnf) {
            cnf.printStackTrace();
        }
        // 创建连接字符串
        String url = "jdbc:mysql://localhost:3306/hotel_management";
        String username = "root";
        String password = "123456";

        // 建立数据库连接
        conn = DriverManager.getConnection(url, username, password);
        return conn;
    }

    // 关闭数据库资源
    public static void destroy(Connection conn, PreparedStatement pstmt, ResultSet rs) {
        try {
            if (rs != null) {
                rs.close();
            }
            if (pstmt != null) {
                pstmt.close();
            }
            if (conn != null) {
                conn.close();
            }
        } catch (SQLException se) {
            se.printStackTrace();
        }
    }
}