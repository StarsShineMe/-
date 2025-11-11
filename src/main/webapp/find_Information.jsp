<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>查询信息</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
<style>
    /* 错误信息样式 */
    .error {
        color: red; /* 设置红色字体 */
        font-weight: bold; /* 使文字加粗 */
        margin: 10px 0;
        font-size: 16px;
    }
</style>
<div class="form-container">
    <h2>根据ID查询信息</h2>
    <form action="findServlet" method="post">
        <div class="form-group">
            <label for="id">请输入ID:</label>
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
        <button type="submit" class="btn">提交</button>
    </form>
    <div class="footer">
        <a href="home.jsp">返回首页</a>
    </div>
</div>
</body>
</html>