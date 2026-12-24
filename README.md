# Java EE 应用开发课程实验仓库

> 班级学生成绩管理系统（score_management）—— 昆明学院 · Java EE 应用开发课程 8 次实验的完整交付仓库。

| 项目 | 内容 |
|---|---|
| 姓名 / 学号 | 李应平 / 24110741045 |
| 班级 | 24 软工一班 |
| 仓库命名 | `javaee-cd-2026-24110741045-liyingping`（规范：`javaee-cd-年份-学号-姓名拼音`） |
| 交付工程 | `实验代码/实验8-final` |

## 一、必备文档

| 文档 | 说明 |
|---|---|
| [需求文档.md](./需求文档.md) | 角色权限、功能需求（FR-01~FR-10）、非功能需求、范围边界、初始化数据、验收标准（AC-01~AC-11） |
| [架构与数据库文档.md](./架构与数据库文档.md) | 总体架构、类职责、请求流程、URL 接口清单、`user` / `score` 表结构、约束索引、初始化数据、备份恢复 |
| [AI_LOG.md](./AI_LOG.md) | 8 次实验中 AI 工具的使用记录、被核查纠正的典型偏差、人工验证手段与声明 |

## 二、仓库结构

```
javaee-cd-2026-24110741045-liyingping/
├── README.md                     # 本文件
├── AI_LOG.md                     # AI 辅助开发使用日志
├── 需求文档.md                   # 需求规格说明
├── 架构与数据库文档.md           # 架构设计与数据库设计
├── 实验报告/                     # 8 份实验报告（李应平+24110741045+实验1~8.docx）
├── 实验代码/                     # 8 套独立的 Maven Web 工程
│   ├── 实验1-hello-servlet/
│   ├── 实验2-jdbc-crud/
│   ├── …
│   └── 实验8-final/              # 交付版：README、验收清单、冒烟脚本、数据库脚本、完整源码
├── pom.xml                       # 早期根工程（内存版 DataStore，非交付版）
├── src/                          # 早期根工程源码（内存版 DataStore，非交付版）
├── .idea / .smarttomcat / .gitignore
```

> 说明：仓库根目录的 `pom.xml` 与 `src/` 是课程前期的内存版练习工程；**最终交付以 `实验代码/实验8-final` 为准**（14 个 Java 类、JDBC + MySQL、含冒烟脚本与验收清单）。

## 三、快速开始（以 `实验代码/实验8-final` 为准）

环境基线：**JDK 1.8.0_261 · Maven 3.8.6 · Tomcat 9.0.85（端口 18080）· MySQL 8.0.45**。

1. 启动 MySQL，执行数据库脚本（可重复执行）：
   `mysql -uroot -p123456 --default-character-set=utf8mb4 < sql/score_management.sql`
   → 得到 4 个账号、9 条成绩；
2. 确认 `JAVA_HOME` 指向 JDK 1.8，Tomcat `server.xml` 的 Connector 端口为 18080；
3. 在 `实验代码/实验8-final` 下执行 `mvn clean package`，得到 `target/score-management.war`；
4. 复制 war 到 Tomcat `webapps/`，启动 Tomcat，日志出现 `Server startup in ... ms`；
5. 浏览器访问 `http://localhost:18080/score-management/`，教师 `teacher / 123456` 登录，指标卡显示 **9 / 6 / 3 / 3**；
6. 可选：执行 `scripts/smoke.ps1` 做部署后冒烟（health-200、db-up、anonymous-302、student-403）。

### 演示账号

| 账号 | 密码 | 角色 | 说明 |
|---|---|---|---|
| teacher | 123456 | 教师 | 张老师，可增删改查全部成绩并查看按科目统计 |
| 20230001 | 123456 | 学生 | 李小明 |
| 20230002 | 123456 | 学生 | 王小华 |
| 20230003 | 123456 | 学生 | 赵小雨 |

### 功能一览

- **教师端** `/teacher/score`：成绩列表、按科目统计（人数 / 平均分 / 及格人数 / 及格率 / 最高分 / 最低分，Java 循环计算不用 SQL 聚合）、新增、修改、删除；
- **学生端** `/student/score`：仅看本人成绩与个人统计，查询条件只取自 Session；
- **安全**：`EncodingFilter` + `AuthFilter`（未登录 302、越权 403）、Session 30 分钟、HttpOnly Cookie、登录防会话固定、全量 `PreparedStatement`；
- **运维**：`/hello`、`/health` 状态页、统一错误页 `error.jsp`、可重复执行的建库脚本、冒烟脚本。

## 四、实验清单

| 实验 | 目录 | 主题 |
|---|---|---|
| 实验 1 | `实验代码/实验1-hello-servlet` | Servlet 入门、`web.xml` 配置、生命周期 |
| 实验 2 | `实验代码/实验2-jdbc-crud` | JDBC 与 MySQL 增删改查 |
| 实验 3 | `实验代码/实验3-session-filter-jstl` | Session、过滤器、JSTL/EL |
| 实验 4 | `实验代码/实验4-ai-mvp` | AI 辅助最小闭环 MVP + AI 审查记录 |
| 实验 5 | `实验代码/实验5-business-deploy` | 业务完善与 Tomcat 部署 |
| 实验 6 | `实验代码/实验6-deploy-toolkit` | 部署脚本工具包 |
| 实验 7 | `实验代码/实验7-deploy-hardening` | 部署加固：健康检查、端口、备份、冒烟 |
| 实验 8 | `实验代码/实验8-final` | 交付版：统一工程结构、验收清单 |

> 各实验目录的详细说明见其 `README.md`，实验报告见 `实验报告/` 目录。