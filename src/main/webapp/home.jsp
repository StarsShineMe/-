<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>医院预约挂号系统</title>
    <style>
        * {
            -webkit-user-select: none;  /* Safari 和 Chrome */
            -moz-user-select: none;     /* Firefox */
            -ms-user-select: none;      /* IE/Edge */
            user-select: none;          /* 标准语法 */
        }
        /* 页面整体样式 */
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }

        /* 顶部渐变背景 */
        .header {
            background: linear-gradient(to right, #d4fc79, #8fd3f4);
            color: black;
            text-align: center;
            padding: 40px;
            font-size: 48px;
            position: relative;
        }

        /* 导航栏 */
        .navbar {
            background: linear-gradient(to right, #c5e692, #a7d4ec);
            overflow: hidden;
            display: flex;
            justify-content: center;
            position: relative;
        }

        .navbar a {
            float: left;
            display: block;
            color: black;
            text-align: center;
            padding: 14px 20px;
            text-decoration: none;
            font-size: 18px;
        }

        .navbar a:hover {
            background-color: #ddd;
            color: white;
        }

        /* 页面内容 */
        .content {
            padding: 20px;
            margin-top: 20px;
            position: relative;
        }

        .content h2 {
            font-size: 24px;
            color: #333;
        }

    </style>
</head>
<body>

<!-- 顶部渐变背景 -->
<div class="header">
    医院预约挂号系统
</div>

<!-- 导航栏 -->
<div class="navbar">
    <a href="add_Information.jsp">添加信息</a>
    <a href="find_Information.jsp">查询信息</a>
    <a href="delete_Information.jsp">删除信息</a>
    <a href="change_Information.jsp">修改信息</a>
    <a href="all_Information.jsp">全部信息</a>
</div>
<iframe src="homePart.jsp" width="100%" height="600px" style="border:none;"></iframe>
</body>
</html>