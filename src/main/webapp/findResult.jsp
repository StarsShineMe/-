<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>添加信息</title>
    <style>
        * {
            -webkit-user-select: none;  /* Safari 和 Chrome */
            -moz-user-select: none;     /* Firefox */
            -ms-user-select: none;      /* IE/Edge */
            user-select: none;          /* 标准语法 */
        }


        /* 第一行居中对齐 */
        .first-line {
            text-align: center;
            font-weight: bold;
        }

        /* 其他行默认左对齐 */
        .other-lines {
            text-align: left;
        }

        /* 页面主体样式 */
        body {
            font-family: 'Arial', sans-serif;
            background: linear-gradient(to right, #d4fc79, #8fd3f4); /* 渐变背景 */
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh; /* 居中对齐 */
        }

        /* 表单容器样式 */
        .form-container {
            background-color: #ffffff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            width: 50%;
            max-width: 600px;
        }

        /* 标题样式 */
        .form-container h2 {
            text-align: center; /* 居中标题 */
            color: #333; /* 设置标题颜色 */
        }

        /* 页脚样式 */
        .form-container .footer {
            text-align: center;
            margin-top: 20px;
            font-size: 14px;
            color: #777; /* 设置页脚颜色 */
        }

        /* 超链接样式 */
        .form-container .footer a {
            color: #007bff; /* 设置链接颜色 */
            text-decoration: none;
        }

        .form-container .footer a:hover {
            text-decoration: underline; /* 鼠标悬停时添加下划线 */
        }
    </style>
</head>
<body>

<div class="form-container">
    <%
        // 获取 request 中的 "information" 属性
        String information = (String) request.getAttribute("information");
        String[] lines = information != null ? information.split("\n") : new String[]{"没有信息"};
    %>

    <!-- 第一行居中显示 -->
    <div class="first-line"><%= lines.length > 0 ? lines[0] : "" %></div>

    <!-- 后续行左对齐显示 -->
    <div class="other-lines">
        <%
            for (int i = 1; i < lines.length; i++) {
                out.println("<p>" + lines[i] + "</p>");
            }
        %>
    </div>

    <div class="footer">
        <a href="home.jsp">返回首页</a>
    </div>
</div>

</body>
</html>