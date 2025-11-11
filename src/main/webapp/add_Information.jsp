<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>添加信息</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>

<div class="form-container">
    <h2>添加信息</h2>
    <form action="addServlet" method="post">

        <div class="form-group">
            <label for="name">姓名:</label>
            <input type="text" id="name" name="name" required>
        </div>

        <div class="form-group">
            <label for="age">年龄:</label>
            <input type="number" id="age" name="age" required>
        </div>

        <div class="form-group">
            <label for="department">科室:</label>
            <input type="text" id="department" name="department" required>
        </div>

        <div class="form-group">
            <label for="doctor">医生:</label>
            <input type="text" id="doctor" name="doctor" required>
        </div>

        <div class="form-group">
            <label for="phone">电话:</label>
            <input type="tel" id="phone" name="phone" pattern="[0-9]{8-13}"  required>
        </div>

        <div class="form-group">
            <label for="appointment_time">预定时间:</label>
            <input type="datetime-local" id="appointment_time" name="appointment_time" required>
        </div>

        <div class="form-group">
            <label for="fee">费用:</label>
            <input type="number" id="fee" name="fee" required step="0.01" min="0">
        </div>

        <button type="submit" class="btn">提交</button>

    </form>
    <div class="footer">
        <a href="home.jsp">返回首页</a>
    </div>
</div>

</body>
</html>