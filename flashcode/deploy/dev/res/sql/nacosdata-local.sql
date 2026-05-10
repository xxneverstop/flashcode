USE `flashcode_nacos_dev`;

INSERT INTO config_info
(data_id, group_id, content, md5, gmt_create, gmt_modified, src_user, src_ip, app_name, tenant_id, c_desc, c_use, effect, `type`, c_schema, encrypted_data_key)
VALUES
('share-redis-dev.yaml', 'DEFAULT_GROUP', 'spring:
  cache:
    type: redis
  data:
    redis:
      host: localhost
      port: 16379
      password: bite@123', 'local-dev', NOW(), NOW(), 'nacos', '127.0.0.1', 'local redis config', 'flashcode-dev', '', '', '', 'yaml', '', ''),
('share-mysql-dev.yaml', 'DEFAULT_GROUP', 'spring:
  datasource:
    url: jdbc:mysql://localhost:13306/flashcode_dev?useSSL=false&autoReconnect=true&characterEncoding=utf8&zeroDateTimeBehavior=convertToNull&serverTimezone=GMT%2B8
    driver-class-name: com.mysql.cj.jdbc.Driver
    username: bitedev
    password: bite@123
    type: com.zaxxer.hikari.HikariDataSource
    hikari:
      pool-name: HikariCP
      minimum-idle: 5
      idle-timeout: 600000
      maximum-pool-size: 10
      auto-commit: true
      max-lifetime: 1800000
      connection-timeout: 30000
      connection-test-query: SELECT 1
mybatis-plus:
  typeAliasesPackage: com.bitejiuyeke.**.domain
  mapperLocations: classpath*:mapper/**.xml
  configuration:
    log-impl: org.apache.ibatis.logging.stdout.StdOutImpl', 'local-dev', NOW(), NOW(), 'nacos', '127.0.0.1', 'local mysql config', 'flashcode-dev', '', '', '', 'yaml', '', ''),
('share-rabbitmq-dev.yaml', 'DEFAULT_GROUP', 'spring:
  rabbitmq:
    port: 15673
    host: localhost
    virtual-host: /
    username: admin
    password: bite@123', 'local-dev', NOW(), NOW(), 'nacos', '127.0.0.1', 'local rabbitmq config', 'flashcode-dev', '', '', '', 'yaml', '', ''),
('bite-portal-dev.yaml', 'DEFAULT_GROUP', 'spring:
  ai:
    dashscope:
      api-key: ${DASHSCOPE_API_KEY:replace-me}
      chat:
        options:
          model: qwen3-coder-plus
      embedding:
        options:
          model: text-embedding-v3
    vectorstore:
      milvus:
        client:
          host: localhost
          port: 19530
        database-name: flashcode_db
        collection-name: app_refs
        initialize-schema: true
        embedding-dimension: 1024
    context-window:
      coder: 1000000

app:
  imageName: flashcode/userapp
  preview:
    host: http://localhost:18082/preview/
    container-name: flashcode-userapp-preview
  deploy:
    host: http://localhost
    maxRetries: 10
    containerName: flashcode-userapp
    nginxPath: D:/workspace/flashcode/flashcode/deploy/dev/app/userapp/deploy/nginx/nginx.conf
    deployPath: D:/workspace/flashcode/flashcode/deploy/dev/data/flashcodedata/userapp/user-deploy

docker:
  host: tcp://localhost:2375
  cert-path:

gitee:
  user-code:
    enabled: false
    rpo: flash-app-code
    branch: master
    owner: replace-me

wx:
  applet:
    app-id: wxced773bb27a21222
    app-secret: 21d9bf91f89d410868dde7f0b7226433

vscode:
  host: http://localhost
  port: 18081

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
        enabled: true', 'local-dev', NOW(), NOW(), 'nacos', '127.0.0.1', 'local portal config', 'flashcode-dev', '', '', '', 'yaml', '', '')
ON DUPLICATE KEY UPDATE
  content = VALUES(content),
  md5 = VALUES(md5),
  gmt_modified = NOW(),
  src_user = VALUES(src_user),
  src_ip = VALUES(src_ip),
  app_name = VALUES(app_name),
  c_desc = VALUES(c_desc),
  `type` = VALUES(`type`),
  encrypted_data_key = VALUES(encrypted_data_key);

INSERT INTO tenant_info (kp, tenant_id, tenant_name, tenant_desc, create_source, gmt_create, gmt_modified)
VALUES ('1', 'flashcode-dev', 'flashcode-dev', 'dev local', 'nacos', UNIX_TIMESTAMP() * 1000, UNIX_TIMESTAMP() * 1000)
ON DUPLICATE KEY UPDATE
  tenant_name = VALUES(tenant_name),
  tenant_desc = VALUES(tenant_desc),
  gmt_modified = VALUES(gmt_modified);

COMMIT;
