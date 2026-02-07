package com.penn.demo;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * Spring Boot 3 + MyBatis-Plus 启动类
 */
@SpringBootApplication
@MapperScan("com.penn.demo.mapper")
public class PennAgentDemoApplication {
    
    public static void main(String[] args) {
        SpringApplication.run(PennAgentDemoApplication.class, args);
        System.out.println("========================================");
        System.out.println("  Penn Agent Demo 启动成功！");
        System.out.println("  访问地址: http://localhost:8080");
        System.out.println("========================================");
    }
}
