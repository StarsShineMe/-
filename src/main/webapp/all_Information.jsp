<%@ page import="com.example.JDBC.dao.registeredsDao" %>
<%@ page import="com.example.JDBC.entity.registered" %>
<%@ page import="java.util.List" %>
<%@ page import="java.sql.SQLException" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>全部信息</title>
    <link rel="stylesheet" href="styles.css">
    <style>
        body {
            font-family: Arial, sans-serif;
        }

        .form-container {
            width: 100%;
            max-width: 1200px; /* 让页面最大宽度固定 */
            margin: 0 auto;
            padding: 20px;
        }

        .data-container {
            display: flex;
            flex-wrap: wrap;
            gap: 20px; /* 增大卡片之间的间距 */
            justify-content: space-around;
            margin-top: 20px; /* 增加顶部的间距 */
        }

        .record-card {
            width: 250px; /* 固定卡片大小 */
            border: 1px solid black;
            padding: 10px;
            text-align: left;
            border-radius: 5px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            background-color: #fff; /* 可选，卡片背景颜色 */
            margin-bottom: 20px; /* 卡片底部的间距 */
        }

        .record-card h3 {
            text-align: center;
        }

        .record-card p {
            margin: 5px 0;
        }

        .delete-btn {
            background-color: red;
            color: white;
            border: none;
            padding: 5px 10px;
            cursor: pointer;
            width: 100%;
        }

        .delete-btn:hover {
            background-color: darkred;
        }

        .footer {
            text-align: center;
            margin-top: 30px;
        }
    </style>
</head>
<body>
<div class="form-container">
    <div class="data-container">
        <%
            registeredsDao dao = new registeredsDao();
            List<registered> registeredList = null;
            try {
                registeredList = dao.allRegistereds();
            } catch (SQLException e) {
                throw new RuntimeException(e);
            }
            if (registeredList != null) {
        %>
        <%
            for (registered registered : registeredList) {
        %>
        <div class="record-card">
            <h3>ID: <%= registered.getId() %></h3 >
            <p><strong>姓名:</strong> <%= registered.getName() %></p>
            <p><strong>年龄:</strong> <%= registered.getAge() %></p>
            <p><strong>科室:</strong> <%= registered.getDepartment() %></p>
            <p><strong>医生:</strong> <%= registered.getDoctor() %></p>
            <p><strong>电话:</strong> <%= registered.getPhone() %></p>
            <p><strong>预定时间:</strong> <%= registered.getAppointment_time() %></p>
            <p><strong>费用:</strong> <%= registered.getFee() %></p>
            <form action="deleteServlet" method="post">
                <input type="hidden" name="id" value="<%= registered.getId() %>"/>
                <button type="submit" class="delete-btn">删除</button>
            </form>
        </div>
        <%
            }
        %>
        <%
        } else {
        %>
        <p>没有数据</p>
        <%
            }
        %>
    </div>
    <div class="footer">
        <a href="home.jsp">返回首页</a>
    </div>
</div>
</body>
</html>