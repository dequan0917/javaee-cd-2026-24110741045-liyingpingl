# AI_LOG —— AI 辅助开发使用日志

| 项目 | 内容 |
|---|---|
| 课程 | Java EE 应用开发 |
| 项目 | 班级学生成绩管理系统（score_management） |
| 姓名 / 学号 | 李应平 / 24110741045 |
| 班级 | 24 软工一班 |
| 仓库 | javaee-cd-2026-24110741045-liyingping |
| 日志整理日期 | 2026 年 12 月 |

## 一、说明

本日志如实记录本次 Java EE 课程 8 次实验中生成式 AI 工具的使用情况：用在哪一步、AI 给出了什么、哪些被采纳、哪些被核查纠正，以及最终如何用实机结果验证。

使用原则：

1. **AI 只出初稿，不直接定稿**。AI 生成的代码和文档一律先读、先改、再提交。
2. **以实机为准，不以 AI 的记忆为准**。JDK 版本、MySQL 版本、库名、账号、演示数据条数，全部回查本机实际输出。
3. **截图来自真实运行**。报告中的运行截图均为本机 Maven 构建、Tomcat 启动、MySQL 查询、浏览器访问后的真实结果，不用 AI 生成图。
4. **敏感信息不外传**。库里的账号密码是本地课程演示用的弱口令（root/123456、teacher/123456），仅用于教学环境，不涉及真实个人数据。

## 二、使用的 AI 工具

| 工具 | 用途 |
|---|---|
| 豆包 AI 助手（对话式编程 / 文档辅助） | 生成 Java Web 代码骨架、SQL 脚本初稿、排查报错、整理实验报告排版 |

> 说明：AI 生成的每段内容都经过人工阅读理解与修改，最终由本人运行验证并提交。

## 三、逐次实验的 AI 使用记录

| 实验 | AI 参与的内容 | 人工核查与修正 | 结论 |
|---|---|---|---|
| 实验 1 hello-servlet | 生成 `HelloServlet` 骨架、`web.xml` 配置初稿、JSP 欢迎页 | 课程要求组件集中配置在 `web.xml`，确认不使用 `@WebServlet` 注解；核对 `/hello` 输出服务器时间、参数回显、生命周期日志；Tomcat 9 实机访问通过 | 采纳骨架，重写配置与输出 |
| 实验 2 jdbc-crud | 生成 `DBUtil`、`ScoreDao`、`UserDao`、建表 SQL、演示数据初稿 | AI 初稿把库名写成 `score_db`，实际项目与报告统一为 `score_management`；驱动改为 `com.mysql.cj.jdbc.Driver`，连接串补 `serverTimezone=Asia/Shanghai`；所有 SQL 改为 `PreparedStatement` 参数绑定；实机导入后核对为 4 个账号、9 条成绩 | 采纳结构，纠正库名与数据 |
| 实验 3 session-filter-jstl | 生成 `AuthFilter`、`EncodingFilter`、登录/学生/教师 Servlet 初稿 | AI 初稿把科目直接拼进 SQL、把分数范围校验写在 Servlet 里；改为参数绑定并把规则抽到 `ScoreService`；实测未登录访问教师页 302 跳 `login.jsp?expired=1`，学生 20230001 访问教师页 403 | 采纳思路，重构安全与分层 |
| 实验 4 ai-mvp | 按“登录 → 查列表 → 新增成绩 → 列表刷新”生成最小闭环初稿 | 逐条审查 AI 初稿，写出 `docs/AI审查记录.md`：纠正 3 处与实机不符的默认值（JDK 1.8.0_202→1.8.0_261、MySQL 8.0.36→8.0.45、演示账号 2024001–2024005→20230001–20230003）；统计逻辑改为 Java 循环计算，不用 SQL 聚合 | 采纳闭环，审查后定稿 |
| 实验 5 business-deploy | 协助整理部署步骤、Maven 打包与 Tomcat 部署命令 | 实机 8080 被其他服务占用，Tomcat Connector 改为 18080；`mvn clean package` 实测 `BUILD SUCCESS`，war 部署后访问 `/score-management/` 正常；不修改本机既有服务 | 部署步骤按实机重写 |
| 实验 6 deploy-toolkit | 生成部署脚本包（启动、停止、备份、冒烟）的框架 | 冒烟脚本首版把断言条数写死成 3/3，实际为 4 项（health-200、db-up、anonymous-302、student-403），改为按实际计数输出；逐一实跑脚本确认返回码 | 采纳脚本框架，修正断言 |
| 实验 7 deploy-hardening | 协助编写 `/health` 探针内容、冒烟脚本、备份说明 | `StatusServlet` 同时映射 `/hello` 与 `/health`，返回服务器时间、初始化时间、上下文路径、Java/Tomcat 版本、数据库状态 UP/DOWN；用 `mysqldump` 实机导出 `score_management_backup.sql`（5,560 字节）；四项断言全部 PASS | 加固项全部实机验证 |
| 实验 8 final | 协助统一 8 套工程结构与 8 份报告口径、起草验收清单 | 交付工程统一为 `com.score` 包 14 个 Java 文件，全量 `javax.servlet` 无 `jakarta`；数据库脚本改为可重复执行（`CREATE DATABASE IF NOT EXISTS` + `INSERT IGNORE`），二次导入后仍为 4 账号 / 9 条成绩；8 份报告班级统一改为“24 软工一班”；补齐仓库根目录的 AI_LOG、需求文档、架构与数据库文档 | 验收清单逐项符合 |

## 四、被核查纠正的典型 AI 偏差

| 序号 | AI 初稿的默认/错误 | 实机核查结果 | 处理方式 |
|---|---|---|---|
| 1 | JDK 版本写 1.8.0_202 | `java -version` 为 1.8.0_261 | 全部文档、报告改为 1.8.0_261 |
| 2 | MySQL 版本写 8.0.36 | `SELECT VERSION()` 为 8.0.45 | 改为 8.0.45 |
| 3 | 数据库名写成 `score_db` | 实际库名 `score_management` | 8 套工程、报告、SQL 全部统一 |
| 4 | 演示账号 2024001–2024005、5 条记录 | 实际 20230001–20230003 三个学生、共 9 条成绩 | 按实际库内容重写报告 |
| 5 | 科目直接拼进 SQL 字符串 | 存在语法错误与注入风险 | 全部改 `PreparedStatement` |
| 6 | 分数范围校验、统计计算写在 Servlet 方法里 | 不符合 Controller–Service–DAO 分层 | 抽到 `ScoreService`，两端复用 |
| 7 | 用 JSTL `fmt:formatNumber` 保留两位小数 | 该实现在 Tomcat 8.5 下忽略 pattern，79.50 显示为 79.5 | 改为 Java 侧 `String.format(Locale.ROOT, "%.2f", …)` |
| 8 | Tomcat 默认端口 8080 | 本机 8080 被其他服务占用 | Connector 改为 18080，并写入文档 |
| 9 | 冒烟脚本断言写死 3/3 | 实际 4 项断言 | 改为按实际条目计数 |

## 五、人工验证手段

- **构建**：每套工程 `mvn clean package`，确认 `BUILD SUCCESS` 并产出 `target/score-management.war`。
- **部署**：Tomcat 9.0.85（端口 18080）部署 war，访问 `/score-management/`。
- **数据库**：MySQL 8.0.45，执行 `sql/score_management.sql`，核对 4 个账号 / 9 条成绩；重复执行脚本两次确认不产生重复数据。
- **功能与权限**：浏览器实测教师登录看到 9 / 6 / 3 / 3 指标卡；未登录 302、学生越权 403；`/health` 返回 200 且数据库 UP。
- **报告**：8 份实验 Word 逐份打开核对，运行截图均为实机截图。

## 六、声明

AI 工具在本课程中承担的是“初稿生成 + 报错排查 + 文档整理”的辅助角色；所有代码均经过本人阅读、修改并在本机运行验证，所有版本号、数据、截图均以实机结果为准。若 AI 输出与实机不符，一律以实机为准并记录在本日志第四节中。