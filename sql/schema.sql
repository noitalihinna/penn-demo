-- ============================================
-- Penn Agent Demo 数据库初始化脚本
-- 创建日期: 2026-02-07
-- 更新时间: 2026-02-07
-- ============================================

-- 创建数据库
CREATE DATABASE IF NOT EXISTS penn_agent_demo DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE penn_agent_demo;

-- 创建用户表
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
    `id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
    `username` varchar(50) NOT NULL COMMENT '用户名',
    `password` varchar(100) NOT NULL COMMENT '密码',
    `email` varchar(100) DEFAULT NULL COMMENT '邮箱',
    `phone` varchar(20) DEFAULT NULL COMMENT '手机号',
    `address` varchar(255) DEFAULT NULL COMMENT '地址',
    `status` tinyint DEFAULT 1 COMMENT '状态: 0-禁用, 1-启用',
    `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_username` (`username`),
    KEY `idx_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户表';

-- 插入测试数据
INSERT INTO `user` (`username`, `password`, `email`, `phone`, `address`, `status`) VALUES
('admin', '123456', 'admin@example.com', '13800138001', '北京市朝阳区', 1),
('test', '123456', 'test@example.com', '13800138002', '上海市浦东新区', 1),
('user1', '123456', 'user1@example.com', '13800138003', '广州市天河区', 1);
