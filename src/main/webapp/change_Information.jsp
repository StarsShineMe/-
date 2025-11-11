<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>修改信息</title>
    <link rel="stylesheet" href="styles.css">
    <style>
        /* 错误信息样式 */
        .error {
            color: red; /* 设置红色字体 */
            font-weight: bold; /* 使文字加粗 */
            margin: 10px 0;
            font-size: 16px;
        }
    </style>
</head>
<body>
<div class="form-container">
    <h2>修改信息</h2>
    <form action="changeServlet" method="POST">
        <div class="form-group">
            <label for="id">需修改数据ID</label>
            <input type="text" id="id" name="id" required>
        </div>
        <%
            String information = (String) request.getAttribute("information");
            if (information != null && information.equals("idNotExist")) {
        %>
        <div class="error">id不存在,请重新输入</div>
        <%
            }
        %>
        <h2>更新信息为</h2>
        <div class="form-group">
            <label for="name">姓名</label>
            <input type="text" id="name" name="name" required>
        </div>
        <div class="form-group">
            <label for="age">年龄</label>
            <input type="number" id="age" name="age" required>
        </div>
        <div class="form-group">
            <label for="department">科室</label>
            <input type="text" id="department" name="department" required>
        </div>
        <div class="form-group">
            <label for="doctor">医生</label>
            <input type="text" id="doctor" name="doctor" required>
        </div>
        <div class="form-group">
            <label for="phone">电话</label>
            <input type="tel" id="phone" name="phone" required>
        </div>
        <div class="form-group">
            <label for="appointment_time">预定时间</label>
            <input type="date" id="appointment_time" name="appointment_time" required>
        </div>
        <div class="form-group">
            <label for="fee">费用</label>
            <input type="number" id="fee" name="fee" required>
        </div>
        <button type="submit" class="btn">提交修改</button>
    </form>

    <div class="footer">
        <a href="home.jsp">返回首页</a>
    </div>
</div>
</body>
</html>