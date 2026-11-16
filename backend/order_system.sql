/*
 Navicat Premium Dump SQL

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 80033 (8.0.33)
 Source Host           : localhost:3306
 Source Schema         : order_system

 Target Server Type    : MySQL
 Target Server Version : 80033 (8.0.33)
 File Encoding         : 65001

 Date: 15/01/2026 19:11:10
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

create database order_system;
use order_system;

-- ----------------------------
-- Table structure for goods_comment
-- ----------------------------
DROP TABLE IF EXISTS `goods_comment`;
CREATE TABLE `goods_comment`  (
  `comment_id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `openid` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '小程序openid',
  `goods_id` int NOT NULL COMMENT '商品id',
  `comment_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '评论内容',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`comment_id`) USING BTREE,
  INDEX `idx_goods_comment_goods`(`goods_id` ASC) USING BTREE,
  INDEX `idx_goods_comment_openid`(`openid` ASC) USING BTREE,
  INDEX `idx_goods_comment_create_time`(`create_time` ASC) USING BTREE,
  CONSTRAINT `goods_comment_ibfk_1` FOREIGN KEY (`openid`) REFERENCES `wx_user` (`openid`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `goods_comment_ibfk_2` FOREIGN KEY (`goods_id`) REFERENCES `sys_goods` (`goods_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '商品评论表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of goods_comment
-- ----------------------------
INSERT INTO `goods_comment` VALUES (1, 'o1234567890123456789012345678', 1, '宫保鸡丁味道很棒，酸甜适中，下次还会点', '2026-01-13 12:05:47');
INSERT INTO `goods_comment` VALUES (2, 'o9876543210987654321098765432', 2, '鱼香肉丝很下饭，配送也很快', '2026-01-13 12:05:47');
INSERT INTO `goods_comment` VALUES (3, 'o5678901234567890123456789012', 4, '回锅肉肥瘦相间，非常美味', '2026-01-13 12:05:47');
INSERT INTO `goods_comment` VALUES (4, 'o1234567890123456789012345678', 7, '汤很鲜美，搭配主食正好', '2026-01-13 12:05:47');

-- ----------------------------
-- Table structure for sys_banner
-- ----------------------------
DROP TABLE IF EXISTS `sys_banner`;
CREATE TABLE `sys_banner`  (
  `ban_id` int NOT NULL AUTO_INCREMENT COMMENT '广告id',
  `goods_id` int NULL DEFAULT NULL COMMENT '菜品id',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `images` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片',
  `status` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '0' COMMENT '0:下架 1:上架',
  `order_num` int NULL DEFAULT 0 COMMENT '序号',
  PRIMARY KEY (`ban_id`) USING BTREE,
  INDEX `goods_id`(`goods_id` ASC) USING BTREE,
  INDEX `idx_sys_banner_status`(`status` ASC) USING BTREE,
  INDEX `idx_sys_banner_order`(`order_num` ASC) USING BTREE,
  CONSTRAINT `sys_banner_ibfk_1` FOREIGN KEY (`goods_id`) REFERENCES `sys_goods` (`goods_id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '广告轮播表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_banner
-- ----------------------------
INSERT INTO `sys_banner` VALUES (1, 1, '宫保鸡丁套餐特价', 'http://ordering-meal-miniprogram.oss-cn-beijing.aliyuncs.com/gg/gg_gbjd.png', '1', 1);
INSERT INTO `sys_banner` VALUES (2, 2, '鱼香肉丝套餐优惠', 'http://ordering-meal-miniprogram.oss-cn-beijing.aliyuncs.com/gg/gg_yxrs.png', '1', 2);
INSERT INTO `sys_banner` VALUES (3, 3, '麻婆豆腐热卖', 'https://example.com/banner3.jpg', '0', 3);

-- ----------------------------
-- Table structure for sys_category
-- ----------------------------
DROP TABLE IF EXISTS `sys_category`;
CREATE TABLE `sys_category`  (
  `category_id` int NOT NULL AUTO_INCREMENT COMMENT '分类id',
  `category_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '分类名称',
  `order_num` int NULL DEFAULT 0 COMMENT '序号',
  PRIMARY KEY (`category_id`) USING BTREE,
  INDEX `idx_sys_category_order`(`order_num` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '商品分类表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_category
-- ----------------------------
INSERT INTO `sys_category` VALUES (1, '热销套餐', 1);
INSERT INTO `sys_category` VALUES (2, '特色小炒', 2);
INSERT INTO `sys_category` VALUES (3, '精美主食', 3);
INSERT INTO `sys_category` VALUES (4, '营养汤品', 4);
INSERT INTO `sys_category` VALUES (5, '清爽饮品', 5);

-- ----------------------------
-- Table structure for sys_goods
-- ----------------------------
DROP TABLE IF EXISTS `sys_goods`;
CREATE TABLE `sys_goods`  (
  `goods_id` int NOT NULL AUTO_INCREMENT COMMENT '菜品id',
  `category_id` int NOT NULL COMMENT '分类id',
  `goods_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '菜品名称',
  `goods_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '菜品路径',
  `goods_desc` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '菜品详情',
  `status` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '0' COMMENT '0:默认 1:热推菜品',
  `goods_unit` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '份' COMMENT '单位',
  `order_num` int NULL DEFAULT 0 COMMENT '序号',
  PRIMARY KEY (`goods_id`) USING BTREE,
  INDEX `idx_sys_goods_category`(`category_id` ASC) USING BTREE,
  INDEX `idx_sys_goods_status`(`status` ASC) USING BTREE,
  INDEX `idx_sys_goods_order`(`order_num` ASC) USING BTREE,
  CONSTRAINT `sys_goods_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `sys_category` (`category_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '商品表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_goods
-- ----------------------------
INSERT INTO `sys_goods` VALUES (1, 1, '宫保鸡丁套餐', 'http://ordering-meal-miniprogram.oss-cn-beijing.aliyuncs.com/goods/gbjd.png', '经典川菜，酸甜可口', '1', '份', 1);
INSERT INTO `sys_goods` VALUES (2, 1, '鱼香肉丝套餐', 'http://ordering-meal-miniprogram.oss-cn-beijing.aliyuncs.com/goods/yxrs.png', '经典川菜，咸甜酸辣兼备', '1', '份', 2);
INSERT INTO `sys_goods` VALUES (3, 2, '麻婆豆腐', 'https://example.com/mbdf.jpg', '正宗川菜，麻辣鲜香', '0', '份', 3);
INSERT INTO `sys_goods` VALUES (4, 2, '回锅肉', 'https://example.com/hgr.jpg', '川菜经典，肥而不腻', '0', '份', 4);
INSERT INTO `sys_goods` VALUES (5, 3, '扬州炒饭', 'https://example.com/yzc.jpg', '粒粒分明，色香味俱全', '0', '份', 5);
INSERT INTO `sys_goods` VALUES (6, 3, '红烧牛肉面', 'https://example.com/hnms.jpg', '汤浓面劲，牛肉软烂', '0', '份', 6);
INSERT INTO `sys_goods` VALUES (7, 4, '紫菜蛋花汤', 'https://example.com/zcdht.jpg', '清淡鲜美，营养丰富', '0', '份', 7);
INSERT INTO `sys_goods` VALUES (8, 5, '酸梅汤', 'https://example.com/smt.jpg', '酸甜解腻，夏日佳品', '0', '杯', 8);

-- ----------------------------
-- Table structure for sys_goods_specs
-- ----------------------------
DROP TABLE IF EXISTS `sys_goods_specs`;
CREATE TABLE `sys_goods_specs`  (
  `specs_id` int NOT NULL AUTO_INCREMENT COMMENT '规格id',
  `goods_id` int NOT NULL COMMENT '菜品id',
  `specs_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '规格名称',
  `goods_price` decimal(10, 2) NOT NULL COMMENT '价格',
  `order_num` int NULL DEFAULT 0 COMMENT '序号',
  PRIMARY KEY (`specs_id`) USING BTREE,
  INDEX `idx_sys_goods_specs_goods`(`goods_id` ASC) USING BTREE,
  CONSTRAINT `sys_goods_specs_ibfk_1` FOREIGN KEY (`goods_id`) REFERENCES `sys_goods` (`goods_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '商品规格表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_goods_specs
-- ----------------------------
INSERT INTO `sys_goods_specs` VALUES (1, 1, '小份', 18.00, 1);
INSERT INTO `sys_goods_specs` VALUES (2, 1, '大份', 25.00, 2);
INSERT INTO `sys_goods_specs` VALUES (3, 2, '小份', 16.00, 1);
INSERT INTO `sys_goods_specs` VALUES (4, 2, '大份', 22.00, 2);
INSERT INTO `sys_goods_specs` VALUES (5, 3, '标准', 12.00, 1);
INSERT INTO `sys_goods_specs` VALUES (6, 4, '标准', 28.00, 1);
INSERT INTO `sys_goods_specs` VALUES (7, 5, '标准', 10.00, 1);
INSERT INTO `sys_goods_specs` VALUES (8, 6, '标准', 15.00, 1);
INSERT INTO `sys_goods_specs` VALUES (9, 7, '标准', 8.00, 1);
INSERT INTO `sys_goods_specs` VALUES (10, 8, '标准', 6.00, 1);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `user_id` int NOT NULL AUTO_INCREMENT COMMENT '用户id',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '登录账户',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '电话',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '性别',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '姓名',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '系统用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 'admin', 'e10adc3949ba59abbe56e057f20f883e', '13800138001', 'admin@example.com', '1', '管理员');
INSERT INTO `sys_user` VALUES (2, 'manager', 'e10adc3949ba59abbe56e057f20f883e', '13800138002', 'manager@example.com', '1', '经理');

-- ----------------------------
-- Table structure for user_address
-- ----------------------------
DROP TABLE IF EXISTS `user_address`;
CREATE TABLE `user_address`  (
  `address_id` int NOT NULL AUTO_INCREMENT COMMENT '地址Id',
  `openid` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '小程序openid',
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '收货人姓名',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '电话',
  `area` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '区域',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '详细地址',
  `status` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '0' COMMENT '是否默认 1:是 0：否',
  PRIMARY KEY (`address_id`) USING BTREE,
  INDEX `idx_user_address_openid`(`openid` ASC) USING BTREE,
  INDEX `idx_user_address_status`(`status` ASC) USING BTREE,
  CONSTRAINT `user_address_ibfk_1` FOREIGN KEY (`openid`) REFERENCES `wx_user` (`openid`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户地址表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_address
-- ----------------------------
INSERT INTO `user_address` VALUES (1, 'o1234567890123456789012345678', '张三', '13800138001', '北京市朝阳区', '北京市朝阳区某街道123号', '1');
INSERT INTO `user_address` VALUES (2, 'o9876543210987654321098765432', '李四', '13800138002', '上海市浦东新区', '上海市浦东新区某街道456号', '1');
INSERT INTO `user_address` VALUES (3, 'o5678901234567890123456789012', '王五', '13800138003', '广州市天河区', '广州市天河区某街道789号', '0');

-- ----------------------------
-- Table structure for user_collect
-- ----------------------------
DROP TABLE IF EXISTS `user_collect`;
CREATE TABLE `user_collect`  (
  `collect_id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `openid` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '小程序openid',
  `goods_id` int NOT NULL COMMENT '商品id',
  PRIMARY KEY (`collect_id`) USING BTREE,
  UNIQUE INDEX `uk_openid_goodsid`(`openid` ASC, `goods_id` ASC) USING BTREE,
  INDEX `goods_id`(`goods_id` ASC) USING BTREE,
  INDEX `idx_user_collect_openid`(`openid` ASC) USING BTREE,
  CONSTRAINT `user_collect_ibfk_1` FOREIGN KEY (`openid`) REFERENCES `wx_user` (`openid`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `user_collect_ibfk_2` FOREIGN KEY (`goods_id`) REFERENCES `sys_goods` (`goods_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户收藏表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_collect
-- ----------------------------
INSERT INTO `user_collect` VALUES (1, 'o1234567890123456789012345678', 1);
INSERT INTO `user_collect` VALUES (2, 'o1234567890123456789012345678', 3);
INSERT INTO `user_collect` VALUES (4, 'o5678901234567890123456789012', 4);
INSERT INTO `user_collect` VALUES (3, 'o9876543210987654321098765432', 2);

-- ----------------------------
-- Table structure for user_order
-- ----------------------------
DROP TABLE IF EXISTS `user_order`;
CREATE TABLE `user_order`  (
  `order_id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `openid` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'openid',
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '姓名',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '电话',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '配送地址',
  `price` decimal(10, 2) NOT NULL COMMENT '价格',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `status` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '0' COMMENT '订单状态：0:待发货 1:已发货 2:已收货 3:取消',
  PRIMARY KEY (`order_id`) USING BTREE,
  INDEX `idx_user_order_openid`(`openid` ASC) USING BTREE,
  INDEX `idx_user_order_status`(`status` ASC) USING BTREE,
  INDEX `idx_user_order_create_time`(`create_time` ASC) USING BTREE,
  CONSTRAINT `user_order_ibfk_1` FOREIGN KEY (`openid`) REFERENCES `wx_user` (`openid`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户订单表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_order
-- ----------------------------
INSERT INTO `user_order` VALUES (1, 'o1234567890123456789012345678', '张三', '13800138001', '北京市朝阳区某街道123号', 33.00, '2026-01-13 12:05:47', '1');
INSERT INTO `user_order` VALUES (2, 'o9876543210987654321098765432', '李四', '13800138002', '上海市浦东新区某街道456号', 22.00, '2026-01-13 12:05:47', '0');
INSERT INTO `user_order` VALUES (3, 'o5678901234567890123456789012', '王五', '13800138003', '广州市天河区某街道789号', 40.00, '2026-01-13 12:05:47', '2');
INSERT INTO `user_order` VALUES (4, 'oaVl11ynEBIGtLv58g8KXPVhR3m8', '', '', ',', 18.00, '2026-01-15 03:40:32', '0');
INSERT INTO `user_order` VALUES (5, 'oaVl11ynEBIGtLv58g8KXPVhR3m8', '', '', ',', 16.00, '2026-01-15 03:41:23', '1');
INSERT INTO `user_order` VALUES (6, 'oaVl11ynEBIGtLv58g8KXPVhR3m8', '', '', ',', 16.00, '2026-01-15 03:51:47', '0');

-- ----------------------------
-- Table structure for user_order_detail
-- ----------------------------
DROP TABLE IF EXISTS `user_order_detail`;
CREATE TABLE `user_order_detail`  (
  `detail_id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `order_id` int NOT NULL COMMENT '订单id',
  `goods_id` int NOT NULL COMMENT '商品id',
  `goods_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '商品图片',
  `goods_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '商品名称',
  `goods_unit` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '单位',
  `price` decimal(10, 2) NOT NULL COMMENT '价格',
  `num` int NOT NULL DEFAULT 1 COMMENT '数量',
  `specs_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '规格',
  PRIMARY KEY (`detail_id`) USING BTREE,
  INDEX `goods_id`(`goods_id` ASC) USING BTREE,
  INDEX `idx_user_order_detail_order`(`order_id` ASC) USING BTREE,
  CONSTRAINT `user_order_detail_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `user_order` (`order_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `user_order_detail_ibfk_2` FOREIGN KEY (`goods_id`) REFERENCES `sys_goods` (`goods_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户订单详情表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_order_detail
-- ----------------------------
INSERT INTO `user_order_detail` VALUES (1, 1, 1, 'https://example.com/gbjd.jpg', '宫保鸡丁套餐', '份', 25.00, 1, '大份');
INSERT INTO `user_order_detail` VALUES (2, 1, 7, 'https://example.com/zcdht.jpg', '紫菜蛋花汤', '份', 8.00, 1, '标准');
INSERT INTO `user_order_detail` VALUES (3, 2, 2, 'https://example.com/yxrs.jpg', '鱼香肉丝套餐', '份', 22.00, 1, '大份');
INSERT INTO `user_order_detail` VALUES (4, 3, 4, 'https://example.com/hgr.jpg', '回锅肉', '份', 28.00, 1, '标准');
INSERT INTO `user_order_detail` VALUES (5, 3, 8, 'https://example.com/smt.jpg', '酸梅汤', '杯', 6.00, 2, '标准');
INSERT INTO `user_order_detail` VALUES (6, 3, 5, 'https://example.com/yzc.jpg', '扬州炒饭', '份', 10.00, 1, '标准');
INSERT INTO `user_order_detail` VALUES (7, 4, 1, 'http://ordering-meal-miniprogram.oss-cn-beijing.aliyuncs.com/goods/gbjd.png', '宫保鸡丁套餐', '份', 18.00, 1, '小份');
INSERT INTO `user_order_detail` VALUES (8, 5, 2, 'http://ordering-meal-miniprogram.oss-cn-beijing.aliyuncs.com/goods/yxrs.png', '鱼香肉丝套餐', '份', 16.00, 1, '小份');
INSERT INTO `user_order_detail` VALUES (9, 6, 2, 'http://ordering-meal-miniprogram.oss-cn-beijing.aliyuncs.com/goods/yxrs.png', '鱼香肉丝套餐', '份', 16.00, 1, '小份');

-- ----------------------------
-- Table structure for wx_user
-- ----------------------------
DROP TABLE IF EXISTS `wx_user`;
CREATE TABLE `wx_user`  (
  `openid` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '主键',
  `nick_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '昵称',
  `avatar_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '头像地址',
  PRIMARY KEY (`openid`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '微信用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wx_user
-- ----------------------------
INSERT INTO `wx_user` VALUES ('o1234567890123456789012345678', '张三', 'https://example.com/avatar1.jpg');
INSERT INTO `wx_user` VALUES ('o5678901234567890123456789012', '王五', 'https://example.com/avatar3.jpg');
INSERT INTO `wx_user` VALUES ('o9876543210987654321098765432', '李四', 'https://example.com/avatar2.jpg');
INSERT INTO `wx_user` VALUES ('oaVl11ynEBIGtLv58g8KXPVhR3m8', 'NULL', '/images/26d4e19a-0a28-4c49-9235-5ab0c2ba0005.jpeg');

SET FOREIGN_KEY_CHECKS = 1;
