<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>医院预约挂号系统 注册</title>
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
    <% String information = (String) request.getAttribute("information");%>
    <script>

        // JavaScript验证函数
        function validateForm() {
            // 获取表单输入元素
            var username = document.getElementById("newUsername").value;
            var password = document.getElementById("newPassword").value;
            var confirmPassword = document.getElementById("confirmPassword").value;

            // 用户名验证：8-16位纯数字
            var usernameRegex = /^[0-9]{8,16}$/;
            // 密码验证：密码必须包含字母和数字，长度在8到24位之间
            var passwordRegex = /^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{8,24}$/;
            if (!usernameRegex.test(username)) {
                alert("用户名必须是8到16位纯数字！");
                return false;
            }else if (!passwordRegex.test(password)){
                alert("密码必须包含字母和数字，且长度为8-24位！");
                return false;
            }else if (password !== confirmPassword){
                alert("两次密码输入不一致！");
                return false;
            }else if(information == null){
                alert("注册成功")
                // 所有验证通过，返回true，允许提交表单
                return true;
            }
        }
    </script>

</head>
<body>
<!-- 注册表单 -->
<div class="login-container" id="registerContainer">
    <h2>注册账户</h2>

    <form action="registeredServlet" method="POST" onsubmit="return validateForm()">
        <div class="input-field">
            <label for="newUsername">用户名：</label>
            <input type="text" id="newUsername" name="newUserName" required placeholder="用户名:8-16位纯数字">
        </div>
        <div class="input-field">
            <label for="newPassword">密码：</label>
            <input type="password" id="newPassword" name="newPassword" required placeholder="密码应包含字母、数字且8-24位构成">
        </div>
        <div class="input-field">
            <label for="confirmPassword">确认密码：</label>
            <input type="password" id="confirmPassword" name="confirmPassword" required placeholder="确认密码,与密码保持一致">
        </div>

        <%-- 如果存在错误信息 'userExist' ，则显示用户名已存在提示 --%>
        <%
            if (information != null && information.equals("userExist")) {
        %>
        <div class="error">用户名已存在，请重新输入。</div>
        <%
            }
        %>

        <div class="input-field">
            <button type="submit" class="submit-btn">注册</button>
        </div>
    </form>

    <div class="footer">
        <p>已经有账户？<a href="login.jsp">登录</a></p>
    </div>
</div>
</body>
</html>