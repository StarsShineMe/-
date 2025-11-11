-- 创建数据库
CREATE DATABASE hotel_management;

USE hotel_management;

-- 删除表（如果存在）
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS registereds;

-- 账户信息表，使用 utf8mb4 字符集
CREATE TABLE users (
                       id INT AUTO_INCREMENT PRIMARY KEY,
                       username VARCHAR(50) NOT NULL UNIQUE,
                       password VARCHAR(50) NOT NULL
) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

-- 挂号单表，使用 utf8mb4 字符集
CREATE TABLE registereds(
                           id INT AUTO_INCREMENT PRIMARY KEY,      -- 自增ID，作为主键
                           name VARCHAR(100) NOT NULL,              -- 姓名，不能为空
                           age INT NOT NULL,                        -- 年龄，不能为空
                           department VARCHAR(100) NOT NULL,        -- 科室，不能为空
                           doctor VARCHAR(100) NOT NULL,            -- 医生，不能为空
                           phone VARCHAR(200) NOT NULL,             -- 电话，可以为空
                           appointment_time DATETIME NOT NULL,      -- 预定时间，不能为空，使用DATETIME类型存储日期和时间
                           fee DECIMAL(10, 2) NOT NULL              -- 费用，不能为NULL，DECIMAL用于存储金额
) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

-- 插入用户数据，包含汉字
INSERT INTO users (username, password)
VALUES
    (10000001, 'a123123123'),
    (10000002, 'a123123123'),
    (10000003, 'a123123123'),
    (10000004, 'a123123123'),
    (10000005, 'a123123123'),
    (10000006, 'a123123123'),
    (10000007, 'a123123123'),
    (10000008, 'a123123123'),
    (10000009, 'a123123123'),
    (10000010, 'a123123123');

INSERT INTO registereds (name, age, department, doctor, phone, appointment_time, fee)
VALUES ('王小明', 28, '眼科', '张医生', '13200001111', '2024-12-20 09:00:00', 150.00);

INSERT INTO registereds (name, age, department, doctor, phone, appointment_time, fee)
VALUES ('刘婷婷', 35, '牙科', '李医生', '13300001111', '2024-12-21 11:30:00', 220.50);

INSERT INTO registereds (name, age, department, doctor, phone, appointment_time, fee)
VALUES ('陈杰', 42, '骨科', '王医生', '13400001111', '2024-12-22 14:00:00', 180.75);

INSERT INTO registereds (name, age, department, doctor, phone, appointment_time, fee)
VALUES ('赵大飞', 71, '内科', '郝医生', '13500001111', '2024-12-23 16:30:00', 190.85);
