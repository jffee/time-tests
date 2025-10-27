/*
Navicat MySQL Data Transfer

Source Server         : 本地连接
Source Server Version : 50505
Source Host           : localhost:3306
Source Database       : db_online_chat_system

Target Server Type    : MYSQL
Target Server Version : 50505
File Encoding         : 65001

Date: 2022-07-30 19:16:47
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for `chat`
-- ----------------------------
DROP TABLE IF EXISTS `chat`;
CREATE TABLE `chat` (
  `id` char(8) NOT NULL DEFAULT '' COMMENT '聊天id',
  `sender` char(8) NOT NULL DEFAULT '' COMMENT '聊天发起者',
  `receiver` char(8) NOT NULL DEFAULT '' COMMENT '聊天接受者',
  `last_time` datetime NOT NULL COMMENT '最后一次聊天时间',
  `sender_show` int(2) NOT NULL DEFAULT '2' COMMENT '聊天发起者是否关闭会话 1：开启  2：关闭',
  `receiver_show` int(2) NOT NULL DEFAULT '2' COMMENT '聊天接受者是否关闭会话 1：开启  2：关闭',
  `unread_sender` int(8) NOT NULL DEFAULT '0' COMMENT '会话发起者未读消息数',
  `unread_receiver` int(8) NOT NULL DEFAULT '0' COMMENT '会话接收者未读消息数',
  `chat_type` int(2) NOT NULL DEFAULT '1' COMMENT '聊天方式：1：单聊；2：群聊',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of chat
-- ----------------------------
INSERT INTO `chat` VALUES ('OgIMQmvE', '', '', '2022-05-20 20:45:27', '2', '2', '0', '0', '2');
INSERT INTO `chat` VALUES ('ysrOsfeW', 'v1AKiEww', 'G7ev3cq2', '2022-07-30 07:34:44', '1', '1', '0', '0', '1');

-- ----------------------------
-- Table structure for `file_message`
-- ----------------------------
DROP TABLE IF EXISTS `file_message`;
CREATE TABLE `file_message` (
  `id` char(8) NOT NULL DEFAULT '' COMMENT '文件消息id',
  `name` varchar(256) NOT NULL DEFAULT '' COMMENT '文件名称',
  `size` bigint(8) NOT NULL DEFAULT '0' COMMENT '文件大小（单位：B）',
  `suffix` varchar(8) NOT NULL DEFAULT '' COMMENT '文件后缀',
  `message_id` char(8) NOT NULL DEFAULT '' COMMENT '所属消息id',
  `url` varchar(256) NOT NULL DEFAULT '' COMMENT '文件存储路径',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of file_message
-- ----------------------------
INSERT INTO `file_message` VALUES ('2CQOaceL', '1.png', '1237683', 'png', 'Dq0ohWQt', '20220520/1653018808916.png');
INSERT INTO `file_message` VALUES ('APCsYEtW', 'user_img.jpg', '32039', 'jpg', 'TztYYfo2', '20220520/1653031398110.jpg');
INSERT INTO `file_message` VALUES ('FNgjXY3P', '111.png', '739354', 'png', 'qXKc2sPm', '20220520/1653010841249.png');
INSERT INTO `file_message` VALUES ('jlwtwt9I', '20220520_162524.mp4', '290594', 'mp4', 'Gqu8SUbB', '20220520/1653035145094.mp4');
INSERT INTO `file_message` VALUES ('m7dVa08Z', 'maven常用命令.txt', '56', 'txt', 'IbgIDi6O', '20220411/1649645837286.txt');
INSERT INTO `file_message` VALUES ('VXB7cdsZ', '补充视频：后台首页电影院数目统计异常bug解决.mp4', '24920061', 'mp4', 'MR0hQOtp', '20220520/1653050727637.mp4');

-- ----------------------------
-- Table structure for `friend`
-- ----------------------------
DROP TABLE IF EXISTS `friend`;
CREATE TABLE `friend` (
  `id` char(8) NOT NULL DEFAULT '' COMMENT '好友id',
  `apply_user` char(8) NOT NULL DEFAULT '' COMMENT '发出申请用户id',
  `receive_user` char(8) NOT NULL DEFAULT '' COMMENT '接收申请用户id',
  `create_time` datetime NOT NULL COMMENT '记录创建时间',
  `remark` varchar(64) NOT NULL DEFAULT '' COMMENT '好友申请备注信息',
  `state` int(2) NOT NULL DEFAULT '1' COMMENT '好友状态 1：正常  2：解除  3：申请',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of friend
-- ----------------------------
INSERT INTO `friend` VALUES ('p2K6yZe2', 'G7ev3cq2', 'v1AKiEww', '2022-04-11 08:33:10', '23424', '1');
INSERT INTO `friend` VALUES ('SVaAtzOp', 'v1AKiEww', 'G7ev3cq2', '2022-04-11 08:33:13', '同意好友请求！', '1');
INSERT INTO `friend` VALUES ('W5Maj8WK', 'G7ev3cq2', 'LyVqIPJK', '2022-04-11 13:54:18', '我是杨杨吖', '3');

-- ----------------------------
-- Table structure for `groups`
-- ----------------------------
DROP TABLE IF EXISTS `groups`;
CREATE TABLE `groups` (
  `id` char(8) NOT NULL DEFAULT '' COMMENT '群聊id',
  `group_pic` varchar(512) NOT NULL DEFAULT '' COMMENT '群聊图片',
  `name` varchar(16) NOT NULL DEFAULT '' COMMENT '群聊名称',
  `info` varchar(512) NOT NULL DEFAULT '' COMMENT '群聊简介',
  `user_id` char(8) NOT NULL DEFAULT '' COMMENT '群聊创建者',
  `create_time` datetime NOT NULL COMMENT '群聊创建时间',
  `chat_id` char(8) NOT NULL DEFAULT '' COMMENT '群聊对应会话信息',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of groups
-- ----------------------------
INSERT INTO `groups` VALUES ('R2CkdN3Y', '', '杨杨吖技术交流群聊', '杨杨吖答疑群', 'G7ev3cq2', '2022-04-11 08:35:34', 'OgIMQmvE');

-- ----------------------------
-- Table structure for `group_item`
-- ----------------------------
DROP TABLE IF EXISTS `group_item`;
CREATE TABLE `group_item` (
  `id` char(8) NOT NULL DEFAULT '' COMMENT '群聊详情id',
  `user_id` char(8) NOT NULL DEFAULT '' COMMENT '群聊用户id',
  `group_id` char(8) NOT NULL DEFAULT '' COMMENT '所属群聊id',
  `create_time` datetime NOT NULL COMMENT '进群时间',
  `unread_count` int(8) NOT NULL DEFAULT '0' COMMENT '未读消息数',
  `show_chat` int(2) NOT NULL DEFAULT '2' COMMENT '展示群聊会话 1：展示  2：不展示',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of group_item
-- ----------------------------
INSERT INTO `group_item` VALUES ('JDoRZvbH', 'v1AKiEww', 'R2CkdN3Y', '2022-04-11 08:35:34', '0', '1');
INSERT INTO `group_item` VALUES ('pTWZm539', 'LyVqIPJK', 'R2CkdN3Y', '2022-04-11 10:58:38', '0', '1');
INSERT INTO `group_item` VALUES ('SG0x7Fqj', 'G7ev3cq2', 'R2CkdN3Y', '2022-04-11 08:35:34', '0', '1');

-- ----------------------------
-- Table structure for `message`
-- ----------------------------
DROP TABLE IF EXISTS `message`;
CREATE TABLE `message` (
  `id` char(8) NOT NULL DEFAULT '' COMMENT '消息id',
  `create_time` datetime NOT NULL COMMENT '发消息时间',
  `message_type` int(2) NOT NULL DEFAULT '1' COMMENT '消息类型：1：文字消息；2：文件消息',
  `chat_id` char(8) NOT NULL DEFAULT '' COMMENT '消息所属聊天id',
  `content` varchar(512) NOT NULL DEFAULT '' COMMENT '消息内容',
  `sender` char(8) NOT NULL DEFAULT '' COMMENT '消息发送者',
  `receiver` char(8) NOT NULL DEFAULT '' COMMENT '消息接收者',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of message
-- ----------------------------
INSERT INTO `message` VALUES ('2EFs1mHj', '2022-04-11 13:56:16', '1', 'OgIMQmvE', '[[%F0%9F%A4%AE]][[%F0%9F%A4%AE]][[%F0%9F%A4%AE]]', 'G7ev3cq2', '');
INSERT INTO `message` VALUES ('2SkgQLFr', '2022-04-11 20:00:39', '1', 'ysrOsfeW', '32424', 'G7ev3cq2', 'v1AKiEww');
INSERT INTO `message` VALUES ('6BbBj7mI', '2022-04-11 10:56:22', '1', 'OgIMQmvE', '你好', 'G7ev3cq2', '');
INSERT INTO `message` VALUES ('AmRknZg4', '2022-04-11 10:59:13', '1', 'OgIMQmvE', '234', 'LyVqIPJK', '');
INSERT INTO `message` VALUES ('Dq0ohWQt', '2022-05-20 11:53:28', '2', 'OgIMQmvE', '1.png', 'G7ev3cq2', '');
INSERT INTO `message` VALUES ('EdBDBgQl', '2022-04-11 10:59:58', '1', 'OgIMQmvE', '你好', 'v1AKiEww', '');
INSERT INTO `message` VALUES ('EJx8wwa8', '2022-05-04 17:55:28', '1', 'ysrOsfeW', '23422222222222222222222222222222222222222222222222222222222222222', 'G7ev3cq2', 'v1AKiEww');
INSERT INTO `message` VALUES ('er6sYqtu', '2022-04-11 10:59:32', '1', 'OgIMQmvE', '哈哈', 'LyVqIPJK', '');
INSERT INTO `message` VALUES ('fdaXZi1I', '2022-07-30 07:34:44', '1', 'ysrOsfeW', '111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111', 'G7ev3cq2', 'v1AKiEww');
INSERT INTO `message` VALUES ('fmEra1TA', '2022-05-20 09:57:18', '1', 'OgIMQmvE', 'sd', 'G7ev3cq2', '');
INSERT INTO `message` VALUES ('FNofNmJA', '2022-04-11 19:47:47', '1', 'ysrOsfeW', '234', 'G7ev3cq2', 'v1AKiEww');
INSERT INTO `message` VALUES ('Gqu8SUbB', '2022-05-20 16:25:45', '2', 'OgIMQmvE', '20220520_162524.mp4', 'G7ev3cq2', '');
INSERT INTO `message` VALUES ('I39ZHJBk', '2022-04-11 10:56:37', '1', 'ysrOsfeW', '你好', 'G7ev3cq2', 'v1AKiEww');
INSERT INTO `message` VALUES ('IbgIDi6O', '2022-04-11 10:57:17', '2', 'OgIMQmvE', 'maven常用命令.txt', 'G7ev3cq2', '');
INSERT INTO `message` VALUES ('MR0hQOtp', '2022-05-20 20:45:27', '2', 'OgIMQmvE', '补充视频：后台首页电影院数目统计异常bug解决.mp4', 'G7ev3cq2', '');
INSERT INTO `message` VALUES ('pxJlJQfo', '2022-04-11 20:00:46', '1', 'ysrOsfeW', '234234', 'G7ev3cq2', 'v1AKiEww');
INSERT INTO `message` VALUES ('qXKc2sPm', '2022-05-20 09:40:41', '2', 'OgIMQmvE', '111.png', 'G7ev3cq2', '');
INSERT INTO `message` VALUES ('RNaZvGKN', '2022-04-11 20:37:55', '1', 'ysrOsfeW', '234234', 'G7ev3cq2', 'v1AKiEww');
INSERT INTO `message` VALUES ('TztYYfo2', '2022-05-20 15:23:18', '2', 'ysrOsfeW', 'user_img.jpg', 'v1AKiEww', 'G7ev3cq2');
INSERT INTO `message` VALUES ('udVViHgB', '2022-04-11 20:44:47', '1', 'ysrOsfeW', '324324', 'v1AKiEww', 'G7ev3cq2');

-- ----------------------------
-- Table structure for `user`
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `id` char(8) NOT NULL DEFAULT '' COMMENT '用户id',
  `username` varchar(8) NOT NULL DEFAULT '' COMMENT '用户昵称',
  `password` varchar(16) NOT NULL DEFAULT '' COMMENT '用户密码',
  `info` varchar(256) NOT NULL DEFAULT '' COMMENT '个人简介',
  `phone` varchar(11) NOT NULL DEFAULT '' COMMENT '手机号码',
  `city` varchar(64) NOT NULL DEFAULT '' COMMENT '居住城市',
  `head_pic` varchar(256) NOT NULL DEFAULT 'common/no_image.jpg' COMMENT '用户头像',
  `sex` int(2) NOT NULL DEFAULT '3' COMMENT '性别：1：男；2：女；3：未知',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES ('G7ev3cq2', '杨杨吖', '123456', '杨杨吖 交流QQ：823208782', '13774559485', '福州', '20220411/1649645771133.jpg', '3');
INSERT INTO `user` VALUES ('LyVqIPJK', '汉堡', '123456', '', '13774559485', '', 'common/no_image.jpg', '3');
INSERT INTO `user` VALUES ('v1AKiEww', '小杨', '123456', '杨杨吖小号', '13774559485', '福州', '20220411/1649645675547.jpg', '1');
