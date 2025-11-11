<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="zh">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>医院预约挂号系统 登录</title>
    <style>
        * {
            -webkit-user-select: none;  /* Safari 和 Chrome */
            -moz-user-select: none;     /* Firefox */
            -ms-user-select: none;      /* IE/Edge */
            user-select: none;          /* 标准语法 */
        }
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(to right, #d4fc79, #8fd3f4);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .login-container {
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            width: 300px;
        }
        h2 {
            text-align: center;
            color: #333;
        }
        .input-field {
            margin: 15px 0;
        }
        .input-field input {
            width: 100%;
            padding: 10px;
            font-size: 14px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        .input-field input:focus {
            border-color: #66afe9;
            outline: none;
        }
        .submit-btn {
            width: 100%;
            padding: 10px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .submit-btn:hover {
            background-color: #45a049;
        }
        .footer {
            text-align: center;
            margin-top: 10px;
        }
        .footer a {
            color: #007BFF;
            text-decoration: none;
        }
        .footer a:hover {
            text-decoration: underline;
        }
        .error {
            color: red;
            font-size: 12px;
            margin-top: 10px;
            text-align: center;
        }
    </style>
</head>
<body>

<!-- 登录表单 -->
<div id="loginForm" class="login-container">
    <form  action="loginServlet" method="POST">
        <h2>医院预约挂号系统</h2>
        <div class="input-field">
            <label for="username">用户名：</label>
            <input type="text" id="username" name="username" required placeholder="请输入用户名">
        </div>
        <div class="input-field">
            <label for="password">密码：</label>
            <input type="password" id="password" name="password" required placeholder="请输入密码">
        </div>

        <%-- 如果存在错误信息 'userOrPasswordError' ，则显示账号或密码错误提示 --%>
        <%
            String information = (String) request.getAttribute("information");
            if (information != null && information.equals("userOrPasswordError")) {
        %>
        <div class="error">账号或密码错误，请重试。</div>
        <%
            }
        %>

        <div class="input-field">
            <button type="submit" class="submit-btn">登录</button>
        </div>
        <div class="footer">
            <p>没有账户？<a href="registered.jsp">注册</a></p>
        </div>
    </form>

</div>


</body>
</html>