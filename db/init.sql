-- 智能办公 Agent 演示数据库（数据来源：老师提供的 agent_08_03.sql）
-- 仅课程演示使用；执行会重建本库的演示表
CREATE DATABASE IF NOT EXISTS agent_08_03 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE agent_08_03;

/*
 Navicat Premium Dump SQL

 Source Server         : chuanming
 Source Server Type    : MySQL
 Source Server Version : 80300 (8.3.0)
 Source Host           : localhost:3306
 Source Schema         : agent_08_03

 Target Server Type    : MySQL
 Target Server Version : 80300 (8.3.0)
 File Encoding         : 65001

 Date: 02/12/2026 08:21:48
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for customer
-- ----------------------------
DROP TABLE IF EXISTS `customer`;
CREATE TABLE `customer`  (
  `user_id` bigint NULL DEFAULT NULL,
  `username` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `registration_date` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `country` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `age` bigint NULL DEFAULT NULL,
  `gender` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `total_spent` double NULL DEFAULT NULL,
  `order_count` bigint NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of customer
-- ----------------------------
INSERT INTO `customer` VALUES (1, '张三', '2023-01-15', '中国', 28, '男', 1250.5, 8);
INSERT INTO `customer` VALUES (2, '李四', '2023-02-10', '中国', 32, '男', 890.75, 6);
INSERT INTO `customer` VALUES (3, '王芳', '2023-03-05', '中国', 35, '女', 1560.25, 10);
INSERT INTO `customer` VALUES (4, '刘洋', '2023-01-22', '中国', 29, '男', 720.3, 5);
INSERT INTO `customer` VALUES (5, '陈静', '2023-02-18', '中国', 41, '女', 2100, 12);
INSERT INTO `customer` VALUES (6, '杨帆', '2023-03-12', '中国', 26, '男', 540.8, 4);
INSERT INTO `customer` VALUES (7, '赵敏', '2023-01-30', '中国', 38, '女', 980.6, 7);
INSERT INTO `customer` VALUES (8, '周伟', '2023-02-25', '中国', 31, '男', 1120.45, 8);
INSERT INTO `customer` VALUES (9, '吴婷', '2023-03-20', '中国', 45, '女', 1850.9, 9);
INSERT INTO `customer` VALUES (10, '郑强', '2023-01-08', '中国', 27, '男', 670.25, 5);
INSERT INTO `customer` VALUES (11, '孙丽', '2023-04-01', '中国', 33, '女', 430.75, 3);
INSERT INTO `customer` VALUES (12, '钱明', '2023-04-05', '中国', 24, '男', 920.5, 6);
INSERT INTO `customer` VALUES (13, '冯娟', '2023-04-10', '中国', 42, '女', 1560.8, 9);
INSERT INTO `customer` VALUES (14, '韩磊', '2023-04-15', '中国', 29, '男', 780.2, 5);
INSERT INTO `customer` VALUES (15, '朱琳', '2023-04-20', '中国', 36, '女', 1340.6, 8);
INSERT INTO `customer` VALUES (16, '秦刚', '2023-05-01', '中国', 31, '男', 620.9, 4);
INSERT INTO `customer` VALUES (17, '许娜', '2023-05-05', '中国', 28, '女', 1890.3, 11);
INSERT INTO `customer` VALUES (18, '何伟', '2023-05-10', '中国', 39, '男', 1050.7, 7);
INSERT INTO `customer` VALUES (19, '吕芳', '2023-05-15', '中国', 26, '女', 460.4, 3);
INSERT INTO `customer` VALUES (20, '施强', '2023-05-20', '中国', 44, '男', 1720.8, 10);
INSERT INTO `customer` VALUES (21, '张娜', '2023-06-01', '中国', 30, '女', 830.25, 6);
INSERT INTO `customer` VALUES (22, '李刚', '2023-06-05', '中国', 33, '男', 1540.5, 9);
INSERT INTO `customer` VALUES (23, '王静', '2023-06-10', '中国', 27, '女', 590.75, 4);
INSERT INTO `customer` VALUES (24, '刘伟', '2023-06-15', '中国', 41, '男', 1980.6, 12);
INSERT INTO `customer` VALUES (25, '陈明', '2023-06-20', '中国', 35, '男', 1210.3, 8);
INSERT INTO `customer` VALUES (26, '杨丽', '2023-07-01', '中国', 29, '女', 720.9, 5);
INSERT INTO `customer` VALUES (27, '赵强', '2023-07-05', '中国', 38, '男', 1630.4, 10);
INSERT INTO `customer` VALUES (28, '周芳', '2023-07-10', '中国', 32, '女', 890.2, 6);
INSERT INTO `customer` VALUES (29, '吴伟', '2023-07-15', '中国', 45, '男', 2140.7, 13);
INSERT INTO `customer` VALUES (30, '郑娜', '2023-07-20', '中国', 28, '女', 530.8, 4);
INSERT INTO `customer` VALUES (31, '孙刚', '2023-08-01', '中国', 34, '男', 1760.3, 11);
INSERT INTO `customer` VALUES (32, '钱芳', '2023-08-05', '中国', 31, '女', 940.6, 7);
INSERT INTO `customer` VALUES (33, '冯伟', '2023-08-10', '中国', 40, '男', 1380.9, 9);
INSERT INTO `customer` VALUES (34, '韩娜', '2023-08-15', '中国', 27, '女', 610.2, 4);
INSERT INTO `customer` VALUES (35, '朱刚', '2023-08-20', '中国', 36, '男', 1520.5, 9);
INSERT INTO `customer` VALUES (36, '秦芳', '2023-09-01', '中国', 33, '女', 780.7, 5);
INSERT INTO `customer` VALUES (37, '许伟', '2023-09-05', '中国', 29, '男', 1960.4, 12);
INSERT INTO `customer` VALUES (38, '何娜', '2023-09-10', '中国', 42, '女', 1250.8, 8);
INSERT INTO `customer` VALUES (39, '吕刚', '2023-09-15', '中国', 35, '男', 870.3, 6);
INSERT INTO `customer` VALUES (40, '施芳', '2023-09-20', '中国', 31, '女', 1430.6, 9);
INSERT INTO `customer` VALUES (41, '张伟', '2023-10-01', '中国', 28, '男', 680.9, 5);
INSERT INTO `customer` VALUES (42, '李娜', '2023-10-05', '中国', 39, '女', 1820.2, 11);
INSERT INTO `customer` VALUES (43, '王刚', '2023-10-10', '中国', 34, '男', 1150.7, 8);
INSERT INTO `customer` VALUES (44, '刘芳', '2023-10-15', '中国', 30, '女', 520.4, 3);
INSERT INTO `customer` VALUES (45, '陈伟', '2023-10-20', '中国', 43, '男', 1670.8, 10);
INSERT INTO `customer` VALUES (46, '杨娜', '2023-11-01', '中国', 32, '女', 810.3, 6);
INSERT INTO `customer` VALUES (47, '赵刚', '2023-11-05', '中国', 37, '男', 1490.6, 9);
INSERT INTO `customer` VALUES (48, '周娜', '2023-11-10', '中国', 29, '女', 640.9, 4);
INSERT INTO `customer` VALUES (49, '吴刚', '2023-11-15', '中国', 41, '男', 2030.2, 13);
INSERT INTO `customer` VALUES (50, '郑芳', '2023-11-20', '中国', 36, '女', 1080.7, 7);
INSERT INTO `customer` VALUES (51, '孙伟', '2024-01-01', '中国', 31, '男', 1570.4, 9);
INSERT INTO `customer` VALUES (52, '钱娜', '2024-01-05', '中国', 28, '女', 730.6, 5);
INSERT INTO `customer` VALUES (53, '冯刚', '2024-01-10', '中国', 40, '男', 1340.9, 8);
INSERT INTO `customer` VALUES (54, '韩芳', '2024-01-15', '中国', 33, '女', 950.2, 6);
INSERT INTO `customer` VALUES (55, '朱伟', '2024-01-20', '中国', 35, '男', 1780.5, 11);
INSERT INTO `customer` VALUES (56, '秦娜', '2024-02-01', '中国', 30, '女', 590.7, 4);
INSERT INTO `customer` VALUES (57, '许刚', '2024-02-05', '中国', 44, '男', 1920.4, 12);
INSERT INTO `customer` VALUES (58, '何芳', '2024-02-10', '中国', 32, '女', 1210.8, 8);
INSERT INTO `customer` VALUES (59, '吕伟', '2024-02-15', '中国', 38, '男', 830.3, 6);
INSERT INTO `customer` VALUES (60, '施娜', '2024-02-20', '中国', 29, '女', 1480.6, 9);
INSERT INTO `customer` VALUES (61, '张刚', '2024-03-01', '中国', 34, '男', 710.9, 5);
INSERT INTO `customer` VALUES (62, '李芳', '2024-03-05', '中国', 41, '女', 1760.2, 11);
INSERT INTO `customer` VALUES (63, '王伟', '2024-03-10', '中国', 36, '男', 1090.7, 7);
INSERT INTO `customer` VALUES (64, '刘娜', '2024-03-15', '中国', 31, '女', 560.4, 4);
INSERT INTO `customer` VALUES (65, '陈刚', '2024-03-20', '中国', 42, '男', 1620.8, 10);
INSERT INTO `customer` VALUES (66, '杨伟', '2024-04-01', '中国', 33, '男', 890.3, 6);
INSERT INTO `customer` VALUES (67, '赵芳', '2024-04-05', '中国', 37, '女', 1530.6, 9);
INSERT INTO `customer` VALUES (68, '周伟', '2024-04-10', '中国', 30, '男', 680.9, 5);
INSERT INTO `customer` VALUES (69, '吴娜', '2024-04-15', '中国', 39, '女', 1980.2, 12);
INSERT INTO `customer` VALUES (70, '郑刚', '2024-04-20', '中国', 35, '男', 1170.7, 8);
INSERT INTO `customer` VALUES (71, '孙芳', '2024-05-01', '中国', 32, '女', 520.4, 3);
INSERT INTO `customer` VALUES (72, '钱伟', '2024-05-05', '中国', 45, '男', 1840.6, 11);
INSERT INTO `customer` VALUES (73, '冯娜', '2024-05-10', '中国', 29, '女', 970.9, 6);
INSERT INTO `customer` VALUES (74, '韩刚', '2024-05-15', '中国', 40, '男', 1420.2, 9);
INSERT INTO `customer` VALUES (75, '朱芳', '2024-05-20', '中国', 34, '女', 760.7, 5);
INSERT INTO `customer` VALUES (76, '秦伟', '2024-06-01', '中国', 38, '男', 1690.4, 10);
INSERT INTO `customer` VALUES (77, '许娜', '2024-06-05', '中国', 31, '女', 630.6, 4);
INSERT INTO `customer` VALUES (78, '何刚', '2024-06-10', '中国', 43, '男', 2050.9, 13);
INSERT INTO `customer` VALUES (79, '吕芳', '2024-06-15', '中国', 36, '女', 1130.2, 7);
INSERT INTO `customer` VALUES (80, '施伟', '2024-06-20', '中国', 33, '男', 850.7, 6);
INSERT INTO `customer` VALUES (81, '张芳', '2024-07-01', '中国', 39, '女', 1810.4, 11);
INSERT INTO `customer` VALUES (82, '李伟', '2024-07-05', '中国', 35, '男', 1050.6, 7);
INSERT INTO `customer` VALUES (83, '王刚', '2024-07-10', '中国', 30, '男', 590.9, 4);
INSERT INTO `customer` VALUES (84, '刘芳', '2024-07-15', '中国', 42, '女', 1580.2, 10);
INSERT INTO `customer` VALUES (85, '陈伟', '2024-07-20', '中国', 37, '男', 920.7, 6);
INSERT INTO `customer` VALUES (86, '杨芳', '2024-08-01', '中国', 34, '女', 1470.4, 9);
INSERT INTO `customer` VALUES (87, '赵伟', '2024-08-05', '中国', 41, '男', 1920.6, 12);
INSERT INTO `customer` VALUES (88, '周刚', '2024-08-10', '中国', 32, '男', 710.9, 5);
INSERT INTO `customer` VALUES (89, '吴芳', '2024-08-15', '中国', 28, '女', 1280.2, 8);
INSERT INTO `customer` VALUES (90, '郑伟', '2024-08-20', '中国', 44, '男', 1730.7, 11);
INSERT INTO `customer` VALUES (91, '孙刚', '2024-09-01', '中国', 36, '男', 960.4, 6);
INSERT INTO `customer` VALUES (92, '钱芳', '2024-09-05', '中国', 31, '女', 540.6, 4);
INSERT INTO `customer` VALUES (93, '冯伟', '2024-09-10', '中国', 39, '男', 1890.9, 12);
INSERT INTO `customer` VALUES (94, '韩芳', '2024-09-15', '中国', 35, '女', 1220.2, 8);
INSERT INTO `customer` VALUES (95, '朱刚', '2024-09-20', '中国', 33, '男', 870.7, 6);
INSERT INTO `customer` VALUES (96, '秦芳', '2024-10-01', '中国', 40, '女', 1650.4, 10);
INSERT INTO `customer` VALUES (97, '许伟', '2024-10-05', '中国', 29, '男', 680.6, 5);
INSERT INTO `customer` VALUES (98, '何芳', '2024-10-10', '中国', 37, '女', 2010.9, 13);
INSERT INTO `customer` VALUES (99, '吕刚', '2024-10-15', '中国', 34, '男', 1150.2, 7);
INSERT INTO `customer` VALUES (100, '施芳', '2024-10-20', '中国', 41, '女', 1380.7, 9);

-- ----------------------------
-- Table structure for customer_behavior
-- ----------------------------
DROP TABLE IF EXISTS `customer_behavior`;
CREATE TABLE `customer_behavior`  (
  `user_id` bigint NULL DEFAULT NULL,
  `product_id` bigint NULL DEFAULT NULL,
  `action` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `action_date` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `device` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of customer_behavior
-- ----------------------------
INSERT INTO `customer_behavior` VALUES (1, 1, '浏览', '2023-11-14', 'iPhone');
INSERT INTO `customer_behavior` VALUES (1, 1, '收藏', '2023-11-14', 'iPhone');
INSERT INTO `customer_behavior` VALUES (1, 1, '购买', '2023-11-15', 'iPhone');
INSERT INTO `customer_behavior` VALUES (2, 5, '浏览', '2023-10-04', 'Android');
INSERT INTO `customer_behavior` VALUES (2, 5, '购买', '2023-10-05', 'Android');
INSERT INTO `customer_behavior` VALUES (3, 9, '浏览', '2023-09-10', 'Mac');
INSERT INTO `customer_behavior` VALUES (3, 9, '收藏', '2023-09-11', 'Mac');
INSERT INTO `customer_behavior` VALUES (3, 9, '购买', '2023-09-12', 'Mac');
INSERT INTO `customer_behavior` VALUES (4, 20, '浏览', '2023-08-24', 'Android');
INSERT INTO `customer_behavior` VALUES (4, 20, '购买', '2023-08-25', 'Android');
INSERT INTO `customer_behavior` VALUES (5, 11, '浏览', '2023-12-04', 'Windows');
INSERT INTO `customer_behavior` VALUES (5, 11, '购买', '2023-12-05', 'Windows');
INSERT INTO `customer_behavior` VALUES (6, 33, '浏览', '2023-07-17', 'Android');
INSERT INTO `customer_behavior` VALUES (6, 33, '购买', '2023-07-18', 'Android');
INSERT INTO `customer_behavior` VALUES (7, 2, '浏览', '2023-11-21', 'iPhone');
INSERT INTO `customer_behavior` VALUES (7, 2, '购买', '2023-11-22', 'iPhone');
INSERT INTO `customer_behavior` VALUES (8, 6, '浏览', '2023-10-29', 'Windows');
INSERT INTO `customer_behavior` VALUES (8, 6, '收藏', '2023-10-29', 'Windows');
INSERT INTO `customer_behavior` VALUES (8, 6, '购买', '2023-10-30', 'Windows');
INSERT INTO `customer_behavior` VALUES (9, 21, '浏览', '2023-12-14', 'iPhone');
INSERT INTO `customer_behavior` VALUES (9, 21, '购买', '2023-12-15', 'iPhone');
INSERT INTO `customer_behavior` VALUES (10, 31, '浏览', '2023-09-04', 'Windows');
INSERT INTO `customer_behavior` VALUES (10, 31, '购买', '2023-09-05', 'Windows');
INSERT INTO `customer_behavior` VALUES (11, 44, '浏览', '2023-08-09', 'iPhone');
INSERT INTO `customer_behavior` VALUES (11, 44, '收藏', '2023-08-09', 'iPhone');
INSERT INTO `customer_behavior` VALUES (11, 44, '购买', '2023-08-10', 'iPhone');
INSERT INTO `customer_behavior` VALUES (12, 3, '浏览', '2023-11-07', 'Android');
INSERT INTO `customer_behavior` VALUES (12, 3, '购买', '2023-11-08', 'Android');
INSERT INTO `customer_behavior` VALUES (13, 17, '浏览', '2023-12-24', 'Windows');
INSERT INTO `customer_behavior` VALUES (13, 17, '购买', '2023-12-25', 'Windows');
INSERT INTO `customer_behavior` VALUES (14, 25, '浏览', '2024-01-04', 'Android');
INSERT INTO `customer_behavior` VALUES (14, 25, '购买', '2024-01-05', 'Android');
INSERT INTO `customer_behavior` VALUES (15, 39, '浏览', '2023-10-17', 'iPhone');
INSERT INTO `customer_behavior` VALUES (15, 39, '收藏', '2023-10-17', 'iPhone');
INSERT INTO `customer_behavior` VALUES (15, 39, '购买', '2023-10-18', 'iPhone');
INSERT INTO `customer_behavior` VALUES (16, 50, '浏览', '2023-09-21', 'Windows');
INSERT INTO `customer_behavior` VALUES (16, 50, '购买', '2023-09-22', 'Windows');
INSERT INTO `customer_behavior` VALUES (17, 8, '浏览', '2023-12-09', 'Android');
INSERT INTO `customer_behavior` VALUES (17, 8, '购买', '2023-12-10', 'Android');
INSERT INTO `customer_behavior` VALUES (18, 12, '浏览', '2024-01-14', 'iPhone');
INSERT INTO `customer_behavior` VALUES (18, 12, '购买', '2024-01-15', 'iPhone');
INSERT INTO `customer_behavior` VALUES (19, 55, '浏览', '2023-11-04', 'Android');
INSERT INTO `customer_behavior` VALUES (19, 55, '购买', '2023-11-05', 'Android');
INSERT INTO `customer_behavior` VALUES (20, 69, '浏览', '2023-10-11', 'Windows');
INSERT INTO `customer_behavior` VALUES (20, 69, '收藏', '2023-10-11', 'Windows');
INSERT INTO `customer_behavior` VALUES (20, 69, '购买', '2023-10-12', 'Windows');
INSERT INTO `customer_behavior` VALUES (21, 4, '浏览', '2023-12-27', 'iPhone');
INSERT INTO `customer_behavior` VALUES (21, 4, '购买', '2023-12-28', 'iPhone');
INSERT INTO `customer_behavior` VALUES (22, 14, '浏览', '2024-01-07', 'Android');
INSERT INTO `customer_behavior` VALUES (22, 14, '购买', '2024-01-08', 'Android');
INSERT INTO `customer_behavior` VALUES (23, 59, '浏览', '2023-09-14', 'Windows');
INSERT INTO `customer_behavior` VALUES (23, 59, '购买', '2023-09-15', 'Windows');
INSERT INTO `customer_behavior` VALUES (24, 7, '浏览', '2023-11-19', 'iPhone');
INSERT INTO `customer_behavior` VALUES (24, 7, '购买', '2023-11-20', 'iPhone');
INSERT INTO `customer_behavior` VALUES (25, 19, '浏览', '2023-10-24', 'Windows');
INSERT INTO `customer_behavior` VALUES (25, 19, '收藏', '2023-10-24', 'Windows');
INSERT INTO `customer_behavior` VALUES (25, 19, '购买', '2023-10-25', 'Windows');
INSERT INTO `customer_behavior` VALUES (26, 10, '浏览', '2024-01-11', 'Android');
INSERT INTO `customer_behavior` VALUES (26, 10, '购买', '2024-01-12', 'Android');
INSERT INTO `customer_behavior` VALUES (27, 22, '浏览', '2023-12-04', 'iPhone');
INSERT INTO `customer_behavior` VALUES (27, 22, '购买', '2023-12-05', 'iPhone');
INSERT INTO `customer_behavior` VALUES (28, 30, '浏览', '2023-09-29', 'Windows');
INSERT INTO `customer_behavior` VALUES (28, 30, '购买', '2023-09-30', 'Windows');
INSERT INTO `customer_behavior` VALUES (29, 26, '浏览', '2023-11-14', 'Mac');
INSERT INTO `customer_behavior` VALUES (29, 26, '收藏', '2023-11-14', 'Mac');
INSERT INTO `customer_behavior` VALUES (29, 26, '购买', '2023-11-15', 'Mac');
INSERT INTO `customer_behavior` VALUES (30, 35, '浏览', '2024-01-19', 'Android');
INSERT INTO `customer_behavior` VALUES (30, 35, '购买', '2024-01-20', 'Android');
INSERT INTO `customer_behavior` VALUES (31, 40, '浏览', '2023-10-07', 'iPhone');
INSERT INTO `customer_behavior` VALUES (31, 40, '购买', '2023-10-08', 'iPhone');
INSERT INTO `customer_behavior` VALUES (32, 45, '浏览', '2023-12-17', 'Android');
INSERT INTO `customer_behavior` VALUES (32, 45, '购买', '2023-12-18', 'Android');
INSERT INTO `customer_behavior` VALUES (33, 48, '浏览', '2023-09-24', 'Windows');
INSERT INTO `customer_behavior` VALUES (33, 48, '购买', '2023-09-25', 'Windows');
INSERT INTO `customer_behavior` VALUES (34, 53, '浏览', '2024-01-24', 'Android');
INSERT INTO `customer_behavior` VALUES (34, 53, '购买', '2024-01-25', 'Android');
INSERT INTO `customer_behavior` VALUES (35, 60, '浏览', '2023-11-09', 'iPhone');
INSERT INTO `customer_behavior` VALUES (35, 60, '购买', '2023-11-10', 'iPhone');
INSERT INTO `customer_behavior` VALUES (36, 65, '浏览', '2023-10-14', 'Android');
INSERT INTO `customer_behavior` VALUES (36, 65, '购买', '2023-10-15', 'Android');
INSERT INTO `customer_behavior` VALUES (37, 70, '浏览', '2023-12-29', 'Windows');
INSERT INTO `customer_behavior` VALUES (37, 70, '购买', '2023-12-30', 'Windows');
INSERT INTO `customer_behavior` VALUES (38, 75, '浏览', '2024-01-17', 'Mac');
INSERT INTO `customer_behavior` VALUES (38, 75, '购买', '2024-01-18', 'Mac');
INSERT INTO `customer_behavior` VALUES (39, 80, '浏览', '2023-11-24', 'Android');
INSERT INTO `customer_behavior` VALUES (39, 80, '购买', '2023-11-25', 'Android');
INSERT INTO `customer_behavior` VALUES (40, 85, '浏览', '2023-10-19', 'Windows');
INSERT INTO `customer_behavior` VALUES (40, 85, '购买', '2023-10-20', 'Windows');
INSERT INTO `customer_behavior` VALUES (41, 90, '浏览', '2024-01-29', 'Android');
INSERT INTO `customer_behavior` VALUES (41, 90, '购买', '2024-01-30', 'Android');
INSERT INTO `customer_behavior` VALUES (42, 95, '浏览', '2023-12-09', 'iPhone');
INSERT INTO `customer_behavior` VALUES (42, 95, '购买', '2023-12-10', 'iPhone');
INSERT INTO `customer_behavior` VALUES (43, 99, '浏览', '2023-09-07', 'Windows');
INSERT INTO `customer_behavior` VALUES (43, 99, '购买', '2023-09-08', 'Windows');
INSERT INTO `customer_behavior` VALUES (44, 27, '浏览', '2024-01-04', 'Android');
INSERT INTO `customer_behavior` VALUES (44, 27, '购买', '2024-01-05', 'Android');
INSERT INTO `customer_behavior` VALUES (45, 32, '浏览', '2023-11-29', 'iPhone');
INSERT INTO `customer_behavior` VALUES (45, 32, '购买', '2023-11-30', 'iPhone');
INSERT INTO `customer_behavior` VALUES (46, 37, '浏览', '2023-10-09', 'Windows');
INSERT INTO `customer_behavior` VALUES (46, 37, '购买', '2023-10-10', 'Windows');
INSERT INTO `customer_behavior` VALUES (47, 42, '浏览', '2024-01-14', 'Android');
INSERT INTO `customer_behavior` VALUES (47, 42, '购买', '2024-01-15', 'Android');
INSERT INTO `customer_behavior` VALUES (48, 47, '浏览', '2023-12-19', 'iPhone');
INSERT INTO `customer_behavior` VALUES (48, 47, '购买', '2023-12-20', 'iPhone');
INSERT INTO `customer_behavior` VALUES (49, 52, '浏览', '2023-09-27', 'Windows');
INSERT INTO `customer_behavior` VALUES (49, 52, '购买', '2023-09-28', 'Windows');
INSERT INTO `customer_behavior` VALUES (50, 57, '浏览', '2024-01-21', 'Android');
INSERT INTO `customer_behavior` VALUES (50, 57, '购买', '2024-01-22', 'Android');

-- ----------------------------
-- Table structure for orders
-- ----------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders`  (
  `order_id` bigint NULL DEFAULT NULL,
  `user_id` bigint NULL DEFAULT NULL,
  `order_date` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `product_id` bigint NULL DEFAULT NULL,
  `quantity` bigint NULL DEFAULT NULL,
  `total_amount` double NULL DEFAULT NULL,
  `payment_method` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `order_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of orders
-- ----------------------------
INSERT INTO `orders` VALUES (1, 1, '2023-11-15', 1, 1, 7999, '支付宝', '已完成');
INSERT INTO `orders` VALUES (2, 1, '2023-12-20', 15, 1, 1899, '微信支付', '已完成');
INSERT INTO `orders` VALUES (3, 2, '2023-10-05', 5, 1, 5499, '支付宝', '已完成');
INSERT INTO `orders` VALUES (4, 3, '2023-09-12', 9, 1, 18999, '银行卡', '已完成');
INSERT INTO `orders` VALUES (5, 3, '2023-11-30', 29, 1, 899, '微信支付', '已完成');
INSERT INTO `orders` VALUES (6, 4, '2023-08-25', 20, 2, 798, '支付宝', '已完成');
INSERT INTO `orders` VALUES (7, 5, '2023-12-05', 11, 1, 4299, '微信支付', '已完成');
INSERT INTO `orders` VALUES (8, 5, '2024-01-10', 13, 1, 2399, '支付宝', '已完成');
INSERT INTO `orders` VALUES (9, 6, '2023-07-18', 33, 1, 299, '微信支付', '已完成');
INSERT INTO `orders` VALUES (10, 7, '2023-11-22', 2, 1, 6999, '支付宝', '已完成');
INSERT INTO `orders` VALUES (11, 8, '2023-10-30', 6, 1, 9999, '银行卡', '已完成');
INSERT INTO `orders` VALUES (12, 9, '2023-12-15', 21, 1, 2999, '微信支付', '已完成');
INSERT INTO `orders` VALUES (13, 10, '2023-09-05', 31, 1, 999, '支付宝', '已完成');
INSERT INTO `orders` VALUES (14, 11, '2023-08-10', 44, 1, 2999, '微信支付', '已完成');
INSERT INTO `orders` VALUES (15, 12, '2023-11-08', 3, 1, 6499, '支付宝', '已完成');
INSERT INTO `orders` VALUES (16, 13, '2023-12-25', 17, 1, 16999, '银行卡', '已完成');
INSERT INTO `orders` VALUES (17, 14, '2024-01-05', 25, 1, 5999, '支付宝', '已完成');
INSERT INTO `orders` VALUES (18, 15, '2023-10-18', 39, 1, 6988, '微信支付', '已完成');
INSERT INTO `orders` VALUES (19, 16, '2023-09-22', 50, 1, 2999, '支付宝', '已完成');
INSERT INTO `orders` VALUES (20, 17, '2023-12-10', 8, 1, 7999, '微信支付', '已完成');
INSERT INTO `orders` VALUES (21, 18, '2024-01-15', 12, 1, 3899, '支付宝', '已完成');
INSERT INTO `orders` VALUES (22, 19, '2023-11-05', 55, 1, 999, '微信支付', '已完成');
INSERT INTO `orders` VALUES (23, 20, '2023-10-12', 69, 1, 6999, '银行卡', '已完成');
INSERT INTO `orders` VALUES (24, 21, '2023-12-28', 4, 1, 8999, '支付宝', '已完成');
INSERT INTO `orders` VALUES (25, 22, '2024-01-08', 14, 1, 2499, '微信支付', '已完成');
INSERT INTO `orders` VALUES (26, 23, '2023-09-15', 59, 1, 1699, '支付宝', '已完成');
INSERT INTO `orders` VALUES (27, 24, '2023-11-20', 7, 1, 8999, '银行卡', '已完成');
INSERT INTO `orders` VALUES (28, 25, '2023-10-25', 19, 1, 27999, '支付宝', '已完成');
INSERT INTO `orders` VALUES (29, 26, '2024-01-12', 10, 1, 10999, '微信支付', '已完成');
INSERT INTO `orders` VALUES (30, 27, '2023-12-05', 22, 1, 1488, '支付宝', '已完成');
INSERT INTO `orders` VALUES (31, 28, '2023-09-30', 30, 1, 1299, '微信支付', '已完成');
INSERT INTO `orders` VALUES (32, 29, '2023-11-15', 26, 1, 19999, '银行卡', '已完成');
INSERT INTO `orders` VALUES (33, 30, '2024-01-20', 35, 1, 4999, '支付宝', '已完成');
INSERT INTO `orders` VALUES (34, 31, '2023-10-08', 40, 1, 4788, '微信支付', '已完成');
INSERT INTO `orders` VALUES (35, 32, '2023-12-18', 45, 1, 1499, '支付宝', '已完成');
INSERT INTO `orders` VALUES (36, 33, '2023-09-25', 48, 1, 1299, '微信支付', '已完成');
INSERT INTO `orders` VALUES (37, 34, '2024-01-25', 53, 1, 299, '支付宝', '已完成');
INSERT INTO `orders` VALUES (38, 35, '2023-11-10', 60, 1, 299, '微信支付', '已完成');
INSERT INTO `orders` VALUES (39, 36, '2023-10-15', 65, 1, 4299, '支付宝', '已完成');
INSERT INTO `orders` VALUES (40, 37, '2023-12-30', 70, 1, 12999, '银行卡', '已完成');
INSERT INTO `orders` VALUES (41, 38, '2024-01-18', 75, 1, 13999, '支付宝', '已完成');
INSERT INTO `orders` VALUES (42, 39, '2023-11-25', 80, 1, 4999, '微信支付', '已完成');
INSERT INTO `orders` VALUES (43, 40, '2023-10-20', 85, 1, 8999, '支付宝', '已完成');
INSERT INTO `orders` VALUES (44, 41, '2024-01-30', 90, 1, 4499, '微信支付', '已完成');
INSERT INTO `orders` VALUES (45, 42, '2023-12-10', 95, 1, 1999, '支付宝', '已完成');
INSERT INTO `orders` VALUES (46, 43, '2023-09-08', 99, 1, 4999, '微信支付', '已完成');
INSERT INTO `orders` VALUES (47, 44, '2024-01-05', 27, 1, 5999, '支付宝', '已完成');
INSERT INTO `orders` VALUES (48, 45, '2023-11-30', 32, 1, 599, '微信支付', '已完成');
INSERT INTO `orders` VALUES (49, 46, '2023-10-10', 37, 1, 1999, '支付宝', '已完成');
INSERT INTO `orders` VALUES (50, 47, '2024-01-15', 42, 1, 3999, '微信支付', '已完成');
INSERT INTO `orders` VALUES (51, 48, '2023-12-20', 47, 1, 499, '支付宝', '已完成');
INSERT INTO `orders` VALUES (52, 49, '2023-09-28', 52, 1, 1299, '微信支付', '已完成');
INSERT INTO `orders` VALUES (53, 50, '2024-01-22', 57, 1, 799, '支付宝', '已完成');
INSERT INTO `orders` VALUES (54, 51, '2023-11-05', 62, 2, 398, '微信支付', '已完成');
INSERT INTO `orders` VALUES (55, 52, '2023-10-30', 67, 1, 3699, '支付宝', '已完成');
INSERT INTO `orders` VALUES (56, 53, '2024-01-08', 72, 1, 7999, '银行卡', '已完成');
INSERT INTO `orders` VALUES (57, 54, '2023-12-12', 77, 1, 16999, '支付宝', '已完成');
INSERT INTO `orders` VALUES (58, 55, '2023-09-20', 82, 1, 3699, '微信支付', '已完成');
INSERT INTO `orders` VALUES (59, 56, '2024-01-28', 87, 1, 5999, '支付宝', '已完成');
INSERT INTO `orders` VALUES (60, 57, '2023-11-15', 92, 1, 1299, '微信支付', '已完成');
INSERT INTO `orders` VALUES (61, 58, '2023-10-25', 97, 1, 2999, '支付宝', '已完成');
INSERT INTO `orders` VALUES (62, 59, '2024-01-10', 23, 1, 4999, '微信支付', '已完成');
INSERT INTO `orders` VALUES (63, 60, '2023-12-05', 28, 1, 8999, '支付宝', '已完成');
INSERT INTO `orders` VALUES (64, 61, '2023-09-18', 34, 1, 8999, '银行卡', '已完成');
INSERT INTO `orders` VALUES (65, 62, '2024-01-20', 38, 1, 5699, '支付宝', '已完成');
INSERT INTO `orders` VALUES (66, 63, '2023-11-28', 43, 1, 899, '微信支付', '已完成');
INSERT INTO `orders` VALUES (67, 64, '2023-10-15', 49, 1, 1299, '支付宝', '已完成');
INSERT INTO `orders` VALUES (68, 65, '2024-01-30', 54, 1, 2199, '微信支付', '已完成');
INSERT INTO `orders` VALUES (69, 66, '2023-12-08', 58, 1, 1299, '支付宝', '已完成');
INSERT INTO `orders` VALUES (70, 67, '2023-09-22', 63, 1, 5999, '银行卡', '已完成');
INSERT INTO `orders` VALUES (71, 68, '2024-01-12', 68, 1, 5699, '支付宝', '已完成');
INSERT INTO `orders` VALUES (72, 69, '2023-11-10', 73, 1, 10999, '微信支付', '已完成');
INSERT INTO `orders` VALUES (73, 70, '2023-10-08', 78, 1, 9999, '支付宝', '已完成');
INSERT INTO `orders` VALUES (74, 71, '2024-01-25', 83, 1, 2999, '微信支付', '已完成');
INSERT INTO `orders` VALUES (75, 72, '2023-12-15', 88, 1, 6999, '支付宝', '已完成');
INSERT INTO `orders` VALUES (76, 73, '2023-09-30', 93, 1, 399, '微信支付', '已完成');
INSERT INTO `orders` VALUES (77, 74, '2024-01-18', 98, 1, 3999, '支付宝', '已完成');
INSERT INTO `orders` VALUES (78, 75, '2023-11-22', 16, 1, 1499, '微信支付', '已完成');
INSERT INTO `orders` VALUES (79, 76, '2023-10-18', 24, 1, 3299, '支付宝', '已完成');
INSERT INTO `orders` VALUES (80, 77, '2024-01-08', 36, 1, 3299, '银行卡', '已完成');
INSERT INTO `orders` VALUES (81, 78, '2023-12-28', 41, 1, 2999, '支付宝', '已完成');
INSERT INTO `orders` VALUES (82, 79, '2023-09-15', 46, 1, 599, '微信支付', '已完成');
INSERT INTO `orders` VALUES (83, 80, '2024-01-15', 51, 1, 399, '支付宝', '已完成');
INSERT INTO `orders` VALUES (84, 81, '2023-11-05', 56, 1, 14999, '银行卡', '已完成');
INSERT INTO `orders` VALUES (85, 82, '2023-10-22', 61, 1, 399, '支付宝', '已完成');
INSERT INTO `orders` VALUES (86, 83, '2024-01-20', 66, 1, 3299, '微信支付', '已完成');
INSERT INTO `orders` VALUES (87, 84, '2023-12-10', 71, 1, 8999, '支付宝', '已完成');
INSERT INTO `orders` VALUES (88, 85, '2023-09-25', 76, 1, 29999, '银行卡', '已完成');
INSERT INTO `orders` VALUES (89, 86, '2024-01-28', 81, 1, 5999, '支付宝', '已完成');
INSERT INTO `orders` VALUES (90, 87, '2023-11-18', 86, 1, 7999, '微信支付', '已完成');
INSERT INTO `orders` VALUES (91, 88, '2023-10-12', 91, 1, 799, '支付宝', '已完成');
INSERT INTO `orders` VALUES (92, 89, '2024-01-10', 96, 2, 598, '微信支付', '已完成');
INSERT INTO `orders` VALUES (93, 90, '2023-12-25', 100, 1, 4299, '支付宝', '已完成');
INSERT INTO `orders` VALUES (94, 91, '2023-09-28', 18, 1, 15999, '银行卡', '已完成');
INSERT INTO `orders` VALUES (95, 92, '2024-01-05', 64, 1, 5499, '支付宝', '已完成');
INSERT INTO `orders` VALUES (96, 93, '2023-11-30', 74, 1, 19999, '微信支付', '已完成');
INSERT INTO `orders` VALUES (97, 94, '2023-10-20', 79, 1, 3999, '支付宝', '已完成');
INSERT INTO `orders` VALUES (98, 95, '2024-01-12', 84, 1, 12999, '银行卡', '已完成');
INSERT INTO `orders` VALUES (99, 96, '2023-12-18', 89, 1, 6999, '支付宝', '已完成');
INSERT INTO `orders` VALUES (100, 97, '2023-09-08', 94, 1, 1599, '微信支付', '已完成');

-- ----------------------------
-- Table structure for products
-- ----------------------------
DROP TABLE IF EXISTS `products`;
CREATE TABLE `products`  (
  `product_id` bigint NULL DEFAULT NULL,
  `product_name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `category` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `price` double NULL DEFAULT NULL,
  `stock` bigint NULL DEFAULT NULL,
  `sales_volume` bigint NULL DEFAULT NULL,
  `average_rating` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of products
-- ----------------------------
INSERT INTO `products` VALUES (1, 'iPhone 15 Pro', '手机', 7999, 150, 1200, 4.8);
INSERT INTO `products` VALUES (2, '华为Mate 60 Pro', '手机', 6999, 200, 1800, 4.9);
INSERT INTO `products` VALUES (3, '小米14 Ultra', '手机', 6499, 180, 1500, 4.7);
INSERT INTO `products` VALUES (4, '三星Galaxy S24', '手机', 8999, 100, 800, 4.6);
INSERT INTO `products` VALUES (5, '荣耀Magic6 Pro', '手机', 5499, 250, 2000, 4.8);
INSERT INTO `products` VALUES (6, '联想拯救者Y9000P', '笔记本电脑', 9999, 80, 600, 4.7);
INSERT INTO `products` VALUES (7, '戴尔XPS 13', '笔记本电脑', 8999, 120, 900, 4.6);
INSERT INTO `products` VALUES (8, '华硕天选4', '笔记本电脑', 7999, 150, 1100, 4.5);
INSERT INTO `products` VALUES (9, 'MacBook Pro 16', '笔记本电脑', 18999, 60, 400, 4.9);
INSERT INTO `products` VALUES (10, '华为MateBook X Pro', '笔记本电脑', 10999, 90, 700, 4.8);
INSERT INTO `products` VALUES (11, '索尼PlayStation 5', '游戏主机', 4299, 200, 2500, 4.9);
INSERT INTO `products` VALUES (12, '微软Xbox Series X', '游戏主机', 3899, 180, 1800, 4.7);
INSERT INTO `products` VALUES (13, '任天堂Switch OLED', '游戏主机', 2399, 300, 3500, 4.8);
INSERT INTO `products` VALUES (14, '索尼WH-1000XM5耳机', '耳机', 2499, 150, 1200, 4.8);
INSERT INTO `products` VALUES (15, '苹果AirPods Pro 2', '耳机', 1899, 250, 3000, 4.7);
INSERT INTO `products` VALUES (16, '华为FreeBuds Pro 3', '耳机', 1499, 200, 2200, 4.6);
INSERT INTO `products` VALUES (17, '索尼A7M4相机', '相机', 16999, 50, 300, 4.9);
INSERT INTO `products` VALUES (18, '佳能EOS R6 Mark II', '相机', 15999, 60, 350, 4.8);
INSERT INTO `products` VALUES (19, '尼康Z8相机', '相机', 27999, 30, 150, 4.9);
INSERT INTO `products` VALUES (20, '小米手环8 Pro', '智能穿戴', 399, 500, 10000, 4.6);
INSERT INTO `products` VALUES (21, '苹果Watch Series 9', '智能穿戴', 2999, 200, 1500, 4.8);
INSERT INTO `products` VALUES (22, '华为Watch GT 4', '智能穿戴', 1488, 300, 2800, 4.7);
INSERT INTO `products` VALUES (23, '戴森V12吸尘器', '家电', 4999, 100, 800, 4.8);
INSERT INTO `products` VALUES (24, '美的空调KFR-35GW', '家电', 3299, 150, 1200, 4.5);
INSERT INTO `products` VALUES (25, '海尔冰箱BCD-518WD', '家电', 5999, 80, 600, 4.7);
INSERT INTO `products` VALUES (26, '索尼85英寸电视', '电视', 19999, 40, 200, 4.9);
INSERT INTO `products` VALUES (27, '小米电视S Pro', '电视', 5999, 120, 1500, 4.6);
INSERT INTO `products` VALUES (28, '海信ULED电视', '电视', 8999, 70, 500, 4.7);
INSERT INTO `products` VALUES (29, '罗技MX Master 3S鼠标', '外设', 899, 300, 2500, 4.8);
INSERT INTO `products` VALUES (30, '雷蛇黑寡妇键盘', '外设', 1299, 200, 1800, 4.6);
INSERT INTO `products` VALUES (31, '三星990 Pro固态硬盘', '存储', 999, 400, 5000, 4.9);
INSERT INTO `products` VALUES (32, '西部数据机械硬盘', '存储', 599, 600, 8000, 4.5);
INSERT INTO `products` VALUES (33, '闪迪SD卡128GB', '存储', 299, 800, 12000, 4.7);
INSERT INTO `products` VALUES (34, '苹果iPad Pro', '平板', 8999, 100, 900, 4.8);
INSERT INTO `products` VALUES (35, '华为MatePad Pro', '平板', 4999, 150, 1200, 4.7);
INSERT INTO `products` VALUES (36, '小米平板6 Pro', '平板', 3299, 200, 1800, 4.6);
INSERT INTO `products` VALUES (37, '联想小新平板', '平板', 1999, 250, 2200, 4.5);
INSERT INTO `products` VALUES (38, '佳能G7X Mark III', '相机', 5699, 100, 900, 4.7);
INSERT INTO `products` VALUES (39, '大疆Air 3无人机', '无人机', 6988, 80, 600, 4.9);
INSERT INTO `products` VALUES (40, '大疆Mini 4 Pro', '无人机', 4788, 120, 1000, 4.8);
INSERT INTO `products` VALUES (41, '小米电动滑板车', '出行', 2999, 150, 2000, 4.6);
INSERT INTO `products` VALUES (42, 'Ninebot九号电动车', '出行', 3999, 100, 1200, 4.7);
INSERT INTO `products` VALUES (43, '飞利浦电动牙刷', '个护', 899, 300, 4000, 4.6);
INSERT INTO `products` VALUES (44, '戴森吹风机', '个护', 2999, 120, 1500, 4.8);
INSERT INTO `products` VALUES (45, '松下电动剃须刀', '个护', 1499, 200, 2200, 4.7);
INSERT INTO `products` VALUES (46, '索尼游戏手柄', '游戏配件', 599, 400, 5000, 4.6);
INSERT INTO `products` VALUES (47, '雷蛇游戏鼠标', '游戏配件', 499, 350, 4500, 4.7);
INSERT INTO `products` VALUES (48, '赛睿游戏耳机', '游戏配件', 1299, 180, 1600, 4.6);
INSERT INTO `products` VALUES (49, 'Kindle Paperwhite', '阅读器', 1299, 200, 1800, 4.7);
INSERT INTO `products` VALUES (50, '文石阅读器', '阅读器', 2999, 100, 800, 4.6);
INSERT INTO `products` VALUES (51, '华为路由器AX3 Pro', '网络', 399, 400, 6000, 4.5);
INSERT INTO `products` VALUES (52, '小米路由器AX9000', '网络', 1299, 150, 1200, 4.7);
INSERT INTO `products` VALUES (53, 'TP-LINK路由器', '网络', 299, 500, 8000, 4.4);
INSERT INTO `products` VALUES (54, '华为Sound X音响', '音响', 2199, 120, 1000, 4.8);
INSERT INTO `products` VALUES (55, '小米Sound Pro', '音响', 999, 200, 1800, 4.6);
INSERT INTO `products` VALUES (56, '索尼HT-A9音响', '音响', 14999, 50, 300, 4.9);
INSERT INTO `products` VALUES (57, '罗技C920摄像头', '办公', 799, 300, 3500, 4.7);
INSERT INTO `products` VALUES (58, '微软Surface键盘', '办公', 1299, 200, 1500, 4.6);
INSERT INTO `products` VALUES (59, '爱普生打印机', '办公', 1699, 100, 900, 4.5);
INSERT INTO `products` VALUES (60, '绿联扩展坞', '配件', 299, 500, 7000, 4.6);
INSERT INTO `products` VALUES (61, 'Anker充电宝', '配件', 399, 400, 6000, 4.7);
INSERT INTO `products` VALUES (62, '贝尔金数据线', '配件', 199, 600, 10000, 4.5);
INSERT INTO `products` VALUES (63, 'OPPO Find X7 Ultra', '手机', 5999, 180, 1400, 4.8);
INSERT INTO `products` VALUES (64, 'vivo X100 Pro', '手机', 5499, 200, 1600, 4.7);
INSERT INTO `products` VALUES (65, '一加12', '手机', 4299, 220, 1900, 4.6);
INSERT INTO `products` VALUES (66, '真我GT5 Pro', '手机', 3299, 250, 2200, 4.5);
INSERT INTO `products` VALUES (67, '魅族21', '手机', 3699, 180, 1500, 4.6);
INSERT INTO `products` VALUES (68, '红魔9 Pro', '游戏手机', 5699, 120, 900, 4.8);
INSERT INTO `products` VALUES (69, 'ROG游戏手机8', '游戏手机', 6999, 100, 700, 4.7);
INSERT INTO `products` VALUES (70, '联想ThinkPad X1', '笔记本电脑', 12999, 70, 500, 4.8);
INSERT INTO `products` VALUES (71, '惠普暗影精灵9', '笔记本电脑', 8999, 110, 800, 4.6);
INSERT INTO `products` VALUES (72, '机械革命蛟龙16', '笔记本电脑', 7999, 130, 1000, 4.5);
INSERT INTO `products` VALUES (73, '雷神Zero游戏本', '笔记本电脑', 10999, 90, 600, 4.7);
INSERT INTO `products` VALUES (74, '外星人m16 R2', '笔记本电脑', 19999, 50, 300, 4.9);
INSERT INTO `products` VALUES (75, '技嘉AORUS笔记本', '笔记本电脑', 13999, 60, 400, 4.8);
INSERT INTO `products` VALUES (76, '微星泰坦18', '笔记本电脑', 29999, 30, 150, 4.9);
INSERT INTO `products` VALUES (77, '雷蛇灵刃16', '笔记本电脑', 16999, 80, 500, 4.8);
INSERT INTO `products` VALUES (78, '苹果iMac 24寸', '台式机', 9999, 100, 700, 4.8);
INSERT INTO `products` VALUES (79, '联想天逸510S', '台式机', 3999, 150, 1200, 4.5);
INSERT INTO `products` VALUES (80, '戴尔OptiPlex', '台式机', 4999, 120, 900, 4.6);
INSERT INTO `products` VALUES (81, '华为MateStation', '台式机', 5999, 110, 800, 4.7);
INSERT INTO `products` VALUES (82, '小米迷你主机', '台式机', 3699, 130, 1000, 4.6);
INSERT INTO `products` VALUES (83, '英特尔NUC迷你电脑', '台式机', 2999, 140, 1100, 4.5);
INSERT INTO `products` VALUES (84, '机械师未来战舰', '台式机', 12999, 70, 500, 4.8);
INSERT INTO `products` VALUES (85, '雷神黑武士', '台式机', 8999, 90, 600, 4.7);
INSERT INTO `products` VALUES (86, '名龙堂剑龙', '台式机', 7999, 100, 700, 4.6);
INSERT INTO `products` VALUES (87, '宁美国度主机', '台式机', 5999, 120, 900, 4.5);
INSERT INTO `products` VALUES (88, '武极电脑主机', '台式机', 6999, 110, 800, 4.6);
INSERT INTO `products` VALUES (89, '京天主机', '台式机', 4999, 130, 1000, 4.5);
INSERT INTO `products` VALUES (90, '攀升主机', '台式机', 4499, 140, 1100, 4.6);
INSERT INTO `products` VALUES (91, '三星T7移动硬盘', '存储', 799, 350, 4500, 4.7);
INSERT INTO `products` VALUES (92, '海康威视监控', '安防', 1299, 200, 1500, 4.6);
INSERT INTO `products` VALUES (93, '萤石摄像头', '安防', 399, 400, 6000, 4.5);
INSERT INTO `products` VALUES (94, '小米智能门锁', '智能家居', 1599, 180, 1400, 4.7);
INSERT INTO `products` VALUES (95, '华为智能门锁', '智能家居', 1999, 150, 1200, 4.8);
INSERT INTO `products` VALUES (96, 'Aqara智能开关', '智能家居', 299, 500, 8000, 4.6);
INSERT INTO `products` VALUES (97, '米家扫地机器人', '智能家居', 2999, 120, 1000, 4.7);
INSERT INTO `products` VALUES (98, '石头扫地机器人', '智能家居', 3999, 100, 800, 4.8);
INSERT INTO `products` VALUES (99, '科沃斯扫地机器人', '智能家居', 4999, 80, 600, 4.7);
INSERT INTO `products` VALUES (100, '云鲸扫拖一体机', '智能家居', 4299, 90, 700, 4.8);

-- ----------------------------
-- Table structure for sales
-- ----------------------------
DROP TABLE IF EXISTS `sales`;
CREATE TABLE `sales`  (
  `year` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `total_sales` double NULL DEFAULT NULL,
  `total_orders` bigint NULL DEFAULT NULL,
  `total_quantity_sold` bigint NULL DEFAULT NULL,
  `category` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `average_order_value` double NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sales
-- ----------------------------
INSERT INTO `sales` VALUES ('2023-01', 245000, 450, 520, '手机', 544.44);
INSERT INTO `sales` VALUES ('2023-02', 312500, 580, 680, '手机', 538.79);
INSERT INTO `sales` VALUES ('2023-03', 298000, 520, 610, '手机', 573.08);
INSERT INTO `sales` VALUES ('2023-04', 356800, 620, 730, '手机', 575.48);
INSERT INTO `sales` VALUES ('2023-05', 412000, 750, 890, '手机', 549.33);
INSERT INTO `sales` VALUES ('2023-06', 287500, 530, 630, '笔记本电脑', 542.45);
INSERT INTO `sales` VALUES ('2023-07', 334000, 610, 720, '笔记本电脑', 547.54);
INSERT INTO `sales` VALUES ('2023-08', 298500, 550, 650, '笔记本电脑', 542.73);
INSERT INTO `sales` VALUES ('2023-09', 367000, 680, 810, '笔记本电脑', 539.71);
INSERT INTO `sales` VALUES ('2023-10', 415000, 770, 920, '笔记本电脑', 538.96);
INSERT INTO `sales` VALUES ('2023-11', 189000, 420, 510, '游戏主机', 450);
INSERT INTO `sales` VALUES ('2023-12', 234500, 520, 630, '游戏主机', 450.96);
INSERT INTO `sales` VALUES ('2023-01', 156000, 350, 420, '耳机', 445.71);
INSERT INTO `sales` VALUES ('2023-02', 198000, 440, 530, '耳机', 450);
INSERT INTO `sales` VALUES ('2023-03', 176500, 390, 470, '耳机', 452.56);
INSERT INTO `sales` VALUES ('2023-04', 212000, 480, 580, '耳机', 441.67);
INSERT INTO `sales` VALUES ('2023-05', 245000, 550, 670, '耳机', 445.45);
INSERT INTO `sales` VALUES ('2023-06', 456000, 320, 380, '相机', 1425);
INSERT INTO `sales` VALUES ('2023-07', 523000, 370, 440, '相机', 1413.51);
INSERT INTO `sales` VALUES ('2023-08', 389000, 280, 330, '相机', 1389.29);
INSERT INTO `sales` VALUES ('2023-09', 567000, 410, 490, '相机', 1382.93);
INSERT INTO `sales` VALUES ('2023-10', 498000, 360, 430, '相机', 1383.33);
INSERT INTO `sales` VALUES ('2023-11', 345000, 850, 1050, '智能穿戴', 405.88);
INSERT INTO `sales` VALUES ('2023-12', 412000, 1020, 1280, '智能穿戴', 403.92);
INSERT INTO `sales` VALUES ('2023-01', 234000, 480, 590, '家电', 487.5);
INSERT INTO `sales` VALUES ('2023-02', 287000, 590, 730, '家电', 486.44);
INSERT INTO `sales` VALUES ('2023-03', 256000, 520, 640, '家电', 492.31);
INSERT INTO `sales` VALUES ('2023-04', 312000, 640, 790, '家电', 487.5);
INSERT INTO `sales` VALUES ('2023-05', 356000, 730, 910, '家电', 487.67);
INSERT INTO `sales` VALUES ('2023-06', 167000, 230, 280, '电视', 726.09);
INSERT INTO `sales` VALUES ('2023-07', 198000, 270, 330, '电视', 733.33);
INSERT INTO `sales` VALUES ('2023-08', 154000, 210, 260, '电视', 733.33);
INSERT INTO `sales` VALUES ('2023-09', 223000, 310, 380, '电视', 719.35);
INSERT INTO `sales` VALUES ('2023-10', 245000, 340, 420, '电视', 720.59);
INSERT INTO `sales` VALUES ('2023-11', 345000, 1250, 1580, '外设', 276);
INSERT INTO `sales` VALUES ('2023-12', 412000, 1480, 1890, '外设', 278.38);
INSERT INTO `sales` VALUES ('2023-01', 256000, 890, 1150, '存储', 287.64);
INSERT INTO `sales` VALUES ('2023-02', 312000, 1080, 1400, '存储', 288.89);
INSERT INTO `sales` VALUES ('2023-03', 287000, 990, 1280, '存储', 289.9);
INSERT INTO `sales` VALUES ('2023-04', 356000, 1230, 1590, '存储', 289.43);
INSERT INTO `sales` VALUES ('2023-05', 398000, 1380, 1790, '存储', 288.41);
INSERT INTO `sales` VALUES ('2023-06', 456000, 510, 620, '平板', 894.12);
INSERT INTO `sales` VALUES ('2023-07', 523000, 590, 720, '平板', 886.44);
INSERT INTO `sales` VALUES ('2023-08', 389000, 440, 530, '平板', 884.09);
INSERT INTO `sales` VALUES ('2023-09', 567000, 640, 780, '平板', 885.94);
INSERT INTO `sales` VALUES ('2023-10', 498000, 560, 680, '平板', 889.29);
INSERT INTO `sales` VALUES ('2023-11', 234000, 180, 220, '无人机', 1300);
INSERT INTO `sales` VALUES ('2023-12', 287000, 220, 270, '无人机', 1304.55);
INSERT INTO `sales` VALUES ('2023-01', 156000, 320, 400, '出行', 487.5);
INSERT INTO `sales` VALUES ('2023-02', 198000, 410, 510, '出行', 482.93);
INSERT INTO `sales` VALUES ('2023-03', 176500, 360, 450, '出行', 490.28);
INSERT INTO `sales` VALUES ('2023-04', 212000, 430, 540, '出行', 493.02);
INSERT INTO `sales` VALUES ('2023-05', 245000, 500, 630, '出行', 490);
INSERT INTO `sales` VALUES ('2023-06', 456000, 1020, 1280, '个护', 447.06);
INSERT INTO `sales` VALUES ('2023-07', 523000, 1170, 1470, '个护', 447.01);
INSERT INTO `sales` VALUES ('2023-08', 389000, 870, 1090, '个护', 447.13);
INSERT INTO `sales` VALUES ('2023-09', 567000, 1270, 1600, '个护', 446.46);
INSERT INTO `sales` VALUES ('2023-10', 498000, 1110, 1390, '个护', 448.65);
INSERT INTO `sales` VALUES ('2023-11', 345000, 890, 1120, '游戏配件', 387.64);
INSERT INTO `sales` VALUES ('2023-12', 412000, 1060, 1340, '游戏配件', 388.68);
INSERT INTO `sales` VALUES ('2023-01', 234000, 450, 560, '阅读器', 520);
INSERT INTO `sales` VALUES ('2023-02', 287000, 550, 690, '阅读器', 521.82);
INSERT INTO `sales` VALUES ('2023-03', 256000, 490, 610, '阅读器', 522.45);
INSERT INTO `sales` VALUES ('2023-04', 312000, 600, 750, '阅读器', 520);
INSERT INTO `sales` VALUES ('2023-05', 356000, 680, 850, '阅读器', 523.53);
INSERT INTO `sales` VALUES ('2023-06', 167000, 780, 980, '网络', 214.1);
INSERT INTO `sales` VALUES ('2023-07', 198000, 920, 1160, '网络', 215.22);
INSERT INTO `sales` VALUES ('2023-08', 154000, 720, 900, '网络', 213.89);
INSERT INTO `sales` VALUES ('2023-09', 223000, 1040, 1310, '网络', 214.42);
INSERT INTO `sales` VALUES ('2023-10', 245000, 1140, 1440, '网络', 214.91);
INSERT INTO `sales` VALUES ('2023-11', 456000, 280, 340, '音响', 1628.57);
INSERT INTO `sales` VALUES ('2023-12', 523000, 320, 390, '音响', 1634.38);
INSERT INTO `sales` VALUES ('2023-01', 389000, 240, 290, '音响', 1620.83);
INSERT INTO `sales` VALUES ('2023-02', 567000, 350, 420, '音响', 1620);
INSERT INTO `sales` VALUES ('2023-03', 498000, 310, 380, '音响', 1606.45);
INSERT INTO `sales` VALUES ('2023-04', 345000, 670, 840, '办公', 514.93);
INSERT INTO `sales` VALUES ('2023-05', 412000, 800, 1000, '办公', 515);
INSERT INTO `sales` VALUES ('2023-06', 456000, 890, 1120, '办公', 512.36);
INSERT INTO `sales` VALUES ('2023-07', 523000, 1020, 1280, '办公', 512.75);
INSERT INTO `sales` VALUES ('2023-08', 389000, 760, 950, '办公', 511.84);
INSERT INTO `sales` VALUES ('2023-09', 567000, 1110, 1390, '配件', 510.81);
INSERT INTO `sales` VALUES ('2023-10', 498000, 980, 1230, '配件', 508.16);
INSERT INTO `sales` VALUES ('2023-11', 345000, 680, 850, '配件', 507.35);
INSERT INTO `sales` VALUES ('2023-12', 412000, 810, 1020, '配件', 508.64);
INSERT INTO `sales` VALUES ('2023-01', 456000, 900, 1130, '台式机', 506.67);
INSERT INTO `sales` VALUES ('2023-02', 523000, 1030, 1290, '台式机', 507.77);
INSERT INTO `sales` VALUES ('2023-03', 389000, 770, 960, '台式机', 505.19);
INSERT INTO `sales` VALUES ('2023-04', 567000, 1120, 1400, '台式机', 506.25);
INSERT INTO `sales` VALUES ('2023-05', 498000, 980, 1230, '台式机', 508.16);
INSERT INTO `sales` VALUES ('2023-06', 345000, 340, 420, '安防', 1014.71);
INSERT INTO `sales` VALUES ('2023-07', 412000, 410, 510, '安防', 1004.88);
INSERT INTO `sales` VALUES ('2023-08', 456000, 450, 560, '安防', 1013.33);
INSERT INTO `sales` VALUES ('2023-09', 523000, 520, 650, '安防', 1005.77);
INSERT INTO `sales` VALUES ('2023-10', 498000, 490, 610, '安防', 1016.33);
INSERT INTO `sales` VALUES ('2023-11', 345000, 230, 290, '智能家居', 1500);
INSERT INTO `sales` VALUES ('2023-12', 412000, 270, 340, '智能家居', 1525.93);
INSERT INTO `sales` VALUES ('2023-01', 456000, 300, 380, '智能家居', 1520);
INSERT INTO `sales` VALUES ('2023-02', 523000, 340, 430, '智能家居', 1538.24);
INSERT INTO `sales` VALUES ('2023-03', 389000, 260, 330, '智能家居', 1496.15);
INSERT INTO `sales` VALUES ('2023-04', 567000, 370, 470, '智能家居', 1532.43);
INSERT INTO `sales` VALUES ('2023-05', 498000, 330, 420, '智能家居', 1509.09);



SET FOREIGN_KEY_CHECKS = 1;

-- 应用新增：邮箱登录用户表
CREATE TABLE IF NOT EXISTS app_user (
    id         BIGINT NOT NULL AUTO_INCREMENT,
    email      VARCHAR(120) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uk_app_user_email (email)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COMMENT '邮箱登录用户表';

-- 模块 A：待办 / 日程
CREATE TABLE IF NOT EXISTS todo_item (
    id          BIGINT       NOT NULL AUTO_INCREMENT,
    user_id     BIGINT       NOT NULL COMMENT 'app_user.id',
    title       VARCHAR(200) NOT NULL COMMENT '待办标题',
    description VARCHAR(2000) NULL COMMENT '详细描述',
    due_date    DATETIME     NULL COMMENT '截止时间',
    completed   TINYINT(1)   NOT NULL DEFAULT 0 COMMENT '0 未完成，1 已完成',
    created_at  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    KEY idx_todo_item_user_status (user_id, completed, due_date)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci
  COMMENT = '待办/日程表';
