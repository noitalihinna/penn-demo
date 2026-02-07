# Penn Agent Demo

Spring Boot 3 + MyBatis-Plus 项目模板

## 技术栈

- **Spring Boot 3.2.0**
- **MyBatis-Plus 3.5.5**
- **MySQL 8.0**
- **Lombok**
- **Maven**

## 项目结构

```
penn-agent-demo/
├── src/main/java/com/example/pennagentdemo/
│   ├── PennAgentDemoApplication.java    # 启动类
│   ├── config/                          # 配置类
│   ├── controller/                      # 控制器层
│   ├── entity/                          # 实体类
│   ├── mapper/                          # Mapper接口
│   ├── service/                         # 服务层
│   └── common/                          # 公共类
├── src/main/resources/
│   ├── application.yml                  # 应用配置
│   └── mapper/                          # MyBatis XML映射文件
├── sql/
│   └── schema.sql                       # 数据库初始化脚本
└── pom.xml
```

## 快速开始

### 1. 环境要求

- JDK 17+
- MySQL 8.0+
- Maven 3.6+

### 2. 配置数据库

修改 `src/main/resources/application.yml` 中的数据库连接配置：

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/penn_agent_demo?useUnicode=true&characterEncoding=utf-8&useSSL=false&serverTimezone=Asia/Shanghai
    username: your_username
    password: your_password
```

### 3. 创建数据库

执行 SQL 脚本：

```bash
mysql -u root -p < sql/schema.sql
```

### 4. 运行项目

```bash
mvn spring-boot:run
```

项目启动后访问：http://localhost:8080

## API 接口

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | /user/list | 查询所有用户 |
| GET | /user/page | 分页查询用户 |
| GET | /user/{id} | 根据ID查询用户 |
| POST | /user/add | 新增用户 |
| PUT | /user/update | 修改用户 |
| DELETE | /user/{id} | 删除用户 |
| GET | /user/username/{username} | 根据用户名查询 |

## License

MIT
