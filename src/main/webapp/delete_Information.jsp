<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>删除信息</title>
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
    <h2>删除信息</h2>
    <form action="deleteServlet" method="POST">
        <div class="form-group">
            <label for="id">ID</label>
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
        <button type="submit" class="btn">删除</button>
    </form>
    <div class="footer">
        <a href="home.jsp">返回首页</a>
    </div>
</div>
</body>
</html>