SET NAMES utf8mb4;

use `flashcode_test`;

CREATE TABLE `app` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `user_id` bigint NOT NULL COMMENT '应用所属用户主键id',
  `app_name` varchar(10) DEFAULT NULL COMMENT '应用名称',
  `app_desc` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '应用描述',
  `app_type` tinyint(1) DEFAULT NULL COMMENT '应用类型',
  `app_doc` text COMMENT '应用需求文档',
  `app_screenshot` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '应用截图',
  `preview_url` varchar(50) DEFAULT NULL,
  `deploy_status` tinyint(1) DEFAULT NULL COMMENT '部署状态：0=未部署，1=已部署',
  `app_url` varchar(100) DEFAULT NULL COMMENT '部署成功后应用访问网址',
  PRIMARY KEY (`id`),
  KEY `idx_apps_user` (`user_id`)
) ENGINE = InnoDB AUTO_INCREMENT = 10000001 CHARACTER SET = utf8mb4 COMMENT='应用信息表';


CREATE TABLE `chat_history` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `app_id` bigint NOT NULL COMMENT '应用id',
  `msg_role` tinyint(1) NOT NULL COMMENT '消息类型 0：用户，1：大模型',
  `content` text NOT NULL COMMENT '消息内容',
  PRIMARY KEY (`id`),
  KEY `idx_chat_history_app` (`app_id`)
) ENGINE = InnoDB AUTO_INCREMENT = 10000001 CHARACTER SET = utf8mb4 COMMENT='聊天历史记录表';