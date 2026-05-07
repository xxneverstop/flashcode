package com.bitejiuyeke.bitegiteemcpserver;

import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * 
 */
@Slf4j
@SpringBootApplication
public class BiteGieeMcpServerApplication {
    public static void main(String[] args) {
        SpringApplication.run(BiteGieeMcpServerApplication.class, args);
        log.info("gitee mcp server启动成功");
    }
}