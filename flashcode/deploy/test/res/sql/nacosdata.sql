# 1. 初始化nacos配置数据
# 注意： 此前如果修改过nacos外接数据库名称，此处需确保名称一致

use `flashcode_nacos_test`;
INSERT INTO config_info (data_id,group_id,content,md5,gmt_create,gmt_modified,src_user,src_ip,app_name,tenant_id,c_desc,c_use,effect,`type`,c_schema,encrypted_data_key) VALUES
	 ('share-common-test.yaml','DEFAULT_GROUP','# feign 配置
feign:
  okhttp:
    enabled: true
  httpclient:
    enabled: false
  client:
    config:
      default:
        connectTimeout: 10000
        readTimeout: 10000
  compression:
    request:
      enabled: true
    response:
      enabled: true','aa24e89d40f144f6d7ea2a34a9f868b9','2026-01-29 14:56:36','2026-01-29 14:56:36','nacos','112.46.64.96','通用公共配置','flashcode-test','','','','yaml','',''),
	 ('share-redis-test.yaml','DEFAULT_GROUP','spring:
  cache:
    type: redis
  data:
    redis:
      host: 你的单机部署云服务器内网ip/你的单机部署虚拟机内网ip
      port: 6379
      password: bite@123','2f99b238a0dc181c2cca4c1c7e5cf738','2026-01-29 14:56:36','2026-01-29 14:56:36','nacos','172.19.0.1','通用Redis公共配置','flashcode-test','','','','yaml','',''),
	 ('share-mysql-test.yaml','DEFAULT_GROUP','spring:
  datasource:
    url: jdbc:mysql://你的单机部署云服务器内网ip/你的单机部署虚拟机内网ip:3306/flashcode_test?useSSL=false&autoReconnect=true&characterEncoding=utf8&zeroDateTimeBehavior=convertToNull&serverTimezone=GMT%2B8
    driver-class-name: com.mysql.cj.jdbc.Driver
    username: bitedev
    password: bite@123
    # 指定为HikariDataSource
    type: com.zaxxer.hikari.HikariDataSource
    # hikari连接池配置
    hikari:
      #连接池名
      pool-name: HikariCP
      #最小空闲连接数
      minimum-idle: 5
      # 空闲连接存活最大时间，默认10分钟
      idle-timeout: 600000
      # 连接池最大连接数，默认是10
      maximum-pool-size: 10
      # 此属性控制从池返回的连接的默认自动提交行为,默认值：true
      auto-commit: true
      # 此属性控制池中连接的最长生命周期，值0表示无限生命周期，默认30分钟
      max-lifetime: 1800000
      # 数据库连接超时时间,默认30秒
      connection-timeout: 30000
      # 连接测试query
      connection-test-query: SELECT 1
mybatis-plus:
    # 搜索指定包别名
    typeAliasesPackage: com.bitejiuyeke.**.domain
    # 配置mapper的扫描，找到所有的mapper.xml映射文件
    mapperLocations: classpath*:mapper/**.xml
    configuration:
      log-impl: org.apache.ibatis.logging.stdout.StdOutImpl','a4ca7eb86104d59ec129be53c3ad805d','2026-01-29 14:56:36','2026-01-29 14:56:36','nacos','172.18.0.1','通用mysql公共配置','flashcode-test','','','','yaml','',''),
	 ('bite-gateway-test.yaml','DEFAULT_GROUP','spring:
  cloud:
    gateway:
      discovery:
        locator:
          lowerCaseServiceId: true
          enabled: true
      routes:
        # 用户端服务
        - id: bite-mstemplate
          uri: lb://mstemplate
          predicates:
            - Path=/mstemplate/**
          filters:
            - StripPrefix=1
        # 门户服务
        - id: bite-portal
          uri: lb://bite-portal
          predicates:
            - Path=/portal/**
          filters:
            - StripPrefix=1
        # 鉴权模块
        - id: bite-admin
          uri: lb://bite-admin
          predicates:
            - Path=/admin/**
          filters:
            - StripPrefix=1
        # 文件
        - id: bite-file
          uri: lb://bite-file
          predicates:
            - Path=/file/**
          filters:
            - StripPrefix=1
          metadata:
            response-timeout: 300000
            connect-timeout: 300000

# 安全配置
security:
  # 不校验白名单
  ignore:
    whites:
      - /admin/logout
      - /admin/register
      - /admin/codeLogin
      - /**/login/**
      - /**/send_code/**
      - /**/nologin/**
      - /**/test/**
      - /**/actuator/**','ef74286eb4c9439e64714e73b83b9688','2026-01-29 14:56:36','2026-03-25 15:29:50','nacos','192.168.100.115','网关','flashcode-test','','','','yaml','',''),
	 ('share-sms-test.yaml','DEFAULT_GROUP','sms:
  send-message: false
  send-limit: 200
  code-expiration: 5
  sing-name: "你的短信签名"
  aliyun:
    accessKeyId: 你的阿里云AK
    accessKeySecret: 你的阿里云SK
    endpoint: dysmsapi.aliyuncs.com
    templateCode: 你的阿里云短信模板

email:
  host: smtp.qq.com
  port: 587
  username: 发件人邮箱
  password: 发件人邮箱授权码（开通邮箱SMTP服务时获取到的）
  connection-timeout: 10000
  timeout: 10000
  write-timeout: 10000','ea92a5f90a25e3334c9025bda08383f3','2026-01-29 14:56:36','2026-03-18 11:07:46','nacos','192.168.100.115','短信通用服务','flashcode-test','','','','yaml','',''),
	 ('share-map-test.yaml','DEFAULT_GROUP','map:
  type: qqmap
  enabled: false
  regionenabled: false

qqmap:
  key: 你的腾讯地图KEY
  apiServer: https://apis.map.qq.com','19195726133e9c9cfc420d4064091983','2026-01-29 14:56:36','2026-01-29 14:56:36','nacos','112.46.64.96','公共地图配置','flashcode-test','','','','yaml','',''),
	 ('bite-admin-test.yaml','DEFAULT_GROUP','# 用戶
appuser:
  info:
    defaultAvatar: https://你的阿里云OSS桶名称.oss-cn-chengdu.aliyuncs.com/你的阿里云OSS路径前缀/web/profile/default-avatar.png','f88f0ecaf1e7a076cbf44df05104e1ce','2026-01-29 14:56:36','2026-01-29 14:56:36','nacos','112.46.64.96','基础管理服务','flashcode-test','','','','yaml','',''),
	 ('share-rabbitmq-test.yaml','DEFAULT_GROUP','spring:
  rabbitmq:
    port: 5672
    host: 你的单机部署云服务器内网ip/你的单机部署虚拟机内网ip
    virtual-host: /
    username: admin
    password: bite@123','547905b9da54726573f9a12a50202260','2026-01-29 14:56:36','2026-01-29 14:56:36','nacos','112.46.64.96','通用rabbitmq公共配置','flashcode-test','
','','','yaml','',''),
	 ('bite-file-test.yaml','DEFAULT_GROUP','storage:
  type: oss

oss:
  internal: ${FILE_UPLOAD_INTERNAL:false}
  endpoint: 你的endpoint
  intEndpoint: 你的intEndpoint
  region: 你的region
  accessKeyId: 你的阿里云AK
  accessKeySecret: 你的阿里云SK
  bucketName: 你的阿里云OSS桶名称
  presignedUrlExpireInMinutes: 60
  pathPrefix: 你的阿里云OSS路径前缀/
  expre: 600
  minLen: 0
  maxLen: 1073741824

spring:
  servlet:
    multipart:
      max-file-size: 50MB
      max-request-size: 50MB','2a4cab87e56c5701b2fc25a9dbfb293b','2026-01-29 14:56:36','2026-03-27 11:36:05','nacos','192.168.100.115','文件服务配置','flashcode-test','','','','yaml','',''),
	 ('bite-portal-test.yaml','DEFAULT_GROUP','spring:
  ai:
    dashscope:
      api-key: 你的apikey
      chat:
        options:
          model: qwen3-coder-plus
      embedding:
        options:
          model: text-embedding-v3
    vectorstore:
      milvus:
        client:
          host: 你的单机部署云服务器内网ip/你的单机部署虚拟机内网ip
          port: 19530
        database-name: flashcode_db
        collection-name: app_refs
        initialize-schema: true
        embedding-dimension: 1024
    mcp:
      client:
        type: async
        request-timeout: 60s
        toolcallback:
          enabled: true
        sse:
          connections:
            mcp-server1:
              url: http://你的单机部署云服务器内网ip/你的单机部署虚拟机内网ip:19090
              #url: http://localhost:19090
    context-window:
      coder: 1000000

app:
  imageName: flashcode/userapp
  preview:
    host: http://你的单机部署云服务器内网ip/你的单机部署虚拟机内网ip:19080/preview/
    container-name: flashcode-userapp-preview
  deploy:
    host: http://你的单机部署云服务器内网ip/你的单机部署虚拟机内网ip
    maxRetries: 10
    containerName: flashcode-userapp
    nginxPath: /home/bit/flashcode/test/app/userapp/deploy/nginx/nginx.conf
    deployPath: /home/bit/flashcode/test/data/flashcodedata/userapp/user-deploy

docker:
  host: tcp://你的单机部署云服务器内网ip/你的单机部署虚拟机内网ip:2376
  #证书文件地址
  cert-path: /workspace/cert
  #cert-path: E:\\bitepro\\ai\\flashcode\\deploy\\dev\\app\\config\\cert

gitee:
  user-code:
    rpo: flash-app-code
    branch: master
    owner: Ant_o_liu

# 微信小程序
wx:
  applet:
    app-id: wxced773bb27a21222
    app-secret: 21d9bf91f89d410868dde7f0b7226433

vscode:
  host: http://你的单机部署云服务器内网ip/你的单机部署虚拟机内网ip
  port: 8080

management:
  endpoints:
    web:
      exposure:
        include: prometheus,metrics,health
  endpoint:
    prometheus:
      enabled: true
  prometheus:
    metrics:
      export:
        enabled: true','20c663bf80236fdb3179114629c073c7','2026-01-29 14:56:36','2026-03-27 11:36:23','nacos','192.168.100.115','门户首页服务','flashcode-test','','','','yaml','','');
INSERT INTO config_info (data_id,group_id,content,md5,gmt_create,gmt_modified,src_user,src_ip,app_name,tenant_id,c_desc,c_use,effect,`type`,c_schema,encrypted_data_key) VALUES
	 ('share-caffeine-test.yaml','DEFAULT_GROUP','caffeine:
  build:
    initial-capacity: 128
    maximum-size: 1024
    expire: 60','92e0d0f563d11d8e5e34e8932444ee1e','2026-01-29 14:56:36','2026-01-29 14:56:36','nacos','112.46.64.96','本地缓存公共配置','flashcode-test',NULL,NULL,NULL,'yaml',NULL,''),
	 ('bite-gitee-mcp-server-test.yaml','DEFAULT_GROUP','spring:
  ai:
    mcp:
      server:
        name: my-gitee-mcp-server
        version: 1.0.0
        type: async

gitee:
  api-base-url: https://gitee.com/api/v5
  access-token: 你的access-token','6b59916b168d3801de46a90fa94ba055','2026-03-10 12:05:38','2026-03-27 11:35:45','nacos','192.168.100.115','','flashcode-test','','','','yaml','','');




INSERT INTO tenant_info (kp,tenant_id,tenant_name,tenant_desc,create_source,gmt_create,gmt_modified) VALUES
    ('1','flashcode-test','flashcode-test','测试环境','nacos',unix_timestamp()*1000,unix_timestamp()*1000);
