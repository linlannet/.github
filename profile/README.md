# Linlan · DSH JAVA/RUST · Desktop · Mobile · EFRAME · EMIS

> 一套 **Java / Rust 双引擎独立底座** 的 Agent Harness 生态：两个引擎各自可独立运行，桌面端与多端壳按需接入；配套插件、Skills 与发行包。

[中文](./README.md) | [English](README.en.md)

## 工程一览

| 仓库 | 定位 | 技术栈 | 版本 |
| --- | --- | --- | --- |
| [dsh-java](https://github.com/linlannet/dsh-java) | **Java 引擎底座**：可独立运行的 Agent Harness（服务端 + Web 控制台） | Java 17 · Spring Boot 3.5.16 · Maven | 0.2.3 |
| [dsh-rust](https://github.com/linlannet/dsh-rust) | **Rust 引擎底座**：可独立运行的 Agent Harness（HTTP/SSE + ReAct + SQLite 回放） | Rust 1.85 · Edition 2024 · Axum 0.8 · Tokio · rusqlite | 0.2.3 |
| [dsh-desktop](https://github.com/linlannet/dsh-desktop) | 桌面工作台（可选 Java / Rust 引擎，内置 Agent Runtime） | Tauri 2 · React 19 · TypeScript | 0.2.3 |
| [dsh-mobile](https://github.com/linlannet/dsh-mobile) | Android / iOS / HarmonyOS / 小程序多端壳 | Tauri 2 Mobile · ArkWeb · Taro 4 | 0.2.2 |
| [dsh-java-plugins](https://github.com/linlannet/dsh-java-plugins) | Java 原生插件集合（MySQL / OceanBase / Dameng / Mall） | Java 17 · Spring Boot · SPI | 0.2.2 |
| [dsh-java-release](https://github.com/linlannet/dsh-java-release) | 可直接运行/发布的发行包 | Shell · Spring Boot JAR · H2/MySQL | 0.2.2 |

## 最近更新与在研（2026-12）

**已发布 / 已落地**

- **dsh-desktop 0.2.3**：连接器账号授权与诊断（对齐 dsh-java `ConnectorController`）、EMIS 企业身份 OIDC 登录（PKCE + JWKS）、登录态跨重启保持；智能体运行时支持 **Java / Rust 双引擎选择**（默认 Java JAR，`DSH_AGENT_RUNTIME=rust` 切到独立 Rust 引擎 sidecar）；深链 `dsh://` 全链路打通；LOGO 统一为纯 LL + Dock squircle 白底；CI 构建跨平台化（Windows/Linux/macOS 签名分支）；全端图标派生规则统一
- **dsh-java 0.2.3**（Java 引擎底座）：连接器控制器与账号体系、OIDC 资源服务器；Spring Boot 3.5.16 基线；可独立运行
- **dsh-rust 0.2.3**（Rust 引擎底座）：HTTP/SSE + ReAct + SQLite 回放；与 Java 引擎同契约、**独立实现、独立部署**，可单独运行，也可由 desktop 经 `DSH_AGENT_RUNTIME=rust` 接入
- **dsh-mobile 0.2.2**：多端壳统一消费 desktop H5 产物；iOS 离线构建脚本（`scripts/ios-build-offline.sh`）解决无网络 / 无 Developer Team 环境下的模拟器构建

**正在开发（working tree，尚未发版）**

- **移动端 UI（mobile shell，宿主为 dsh-desktop 的 React 产物）**：对标 iOS / App Store 风格重构——大标题与设置图标同行、发现页分组列表（我的文件 / 数字人 / 技能 / 连接器）、底部 Tab 暂移除「项目」、设置页汉字图标改为苹果 SF Symbols 风格线性 SVG；输入框改为大圆角卡片（placeholder「发消息或按住说话…」、＋ / 模型胶囊 / 麦克风 / 紫色语音键）；修复设置页返回死循环与子项无法进入配置页
- **移动端 H5 投递链路**：`dsh-desktop npm run build` → `dsh-mobile npm run h5:meta` → `npm run deploy:h5`（`h5-dist/` + `harmony/rawfile/h5/` 双宿主 hash 一致）→ 重新编译移动端 App 才会内嵌新 UI

## 架构关系

```mermaid
flowchart TB
  Desktop["dsh-desktop\n(Tauri 2 + React)"]
  Mobile["dsh-mobile\n(Tauri / ArkWeb / 小程序)"]
  subgraph E["Agent Harness 双引擎（独立底座，各自可独立运行）"]
    Java["dsh-java\nJava 引擎 · 8090\nSpring Boot + Web 控制台"]
    Rust["dsh-rust\nRust 引擎 · 8090\nAxum + Tokio + SQLite"]
  end
  Desktop -->|默认 Java JAR / 远程 HTTP+SSE| Java
  Desktop -->|DSH_AGENT_RUNTIME=rust · sidecar| Rust
  Mobile -->|设备配对 + Bearer| Java
  Mobile -. 可选接入 .-> Rust
  Java --> Plugins["dsh-java-plugins"]
  Java --> Skills["内置 Skills\n(dsh-onto-team / md-wecan / read-smart)"]
  Release["dsh-java-release"] -->|拷贝构件| Java
  Java <-. 同契约 · 独立实现 .-> Rust
```

## 快速开始

```bash
git clone https://github.com/linlannet/dsh-java-release
cd dsh-java-release
./package.sh
./start-local-jar.sh
# 打开 http://127.0.0.1:8090
```

## 核心能力

- ReAct 智能体循环与真实工具执行（文件 / Shell / Web / 提问）
- 提交期权限矩阵 + 人工审批，高风险操作默认受控
- Java 原生 / Node sidecar / MCP 三种扩展方式
- 事件溯源会话，可回放、可审计
- 桌面、移动、鸿蒙、小程序共用同一份 UI 产物，一套业务多端落地
- **Agent Harness 双引擎独立底座**：Java（`dsh-java`）与 Rust（`dsh-rust`）各自独立运行、独立部署，同契约、双引擎可选接入，而非主从或复刻关系

## 本体知识工程（Ontology 生态）

本体知识工程以 **deepseek-harness** 为参考基线；DSH 家族自身采用 **Java（`dsh-java`）/ Rust（`dsh-rust`）双引擎独立底座**——两者不是复刻或从属，而是各自可独立运行的 Agent Harness，共享同一套工具契约。`dsh-ontology`（Python）是 deepseek-harness 的 Python 实现。在此之上构建本体双栈：`dsh-java-ontology`（Java 平台层，依赖 Java 引擎 `dsh-java`）扩展 `dsh-ontolab-siis`（Java SIIS 项目层）；`dsh-ontology`（Python 平台层，依赖 deepseek-harness）扩展 `dsh-ontots-siis`（Python SIIS 项目层）。Java 与 Python 两栈为双栈对等实现（同契约、同表结构）。

```mermaid
flowchart TB
  DH["deepseek-harness<br>(参考基线 · Python)"]
  JAVA["dsh-java<br>Java 引擎底座 · 独立运行"]
  RUST["dsh-rust<br>Rust 引擎底座 · 独立运行"]
  JO["dsh-java-ontology<br>Java 平台层 · 8100"]
  JS["dsh-ontolab-siis<br>Java SIIS 项目层 · 8101"]
  PO["dsh-ontology<br>Python 平台层 · 8093"]
  PS["dsh-ontots-siis<br>Python SIIS 项目层 · 8094"]
  JAVA -. 同契约双引擎 .-> RUST
  DH -. Python 实现 .-> PO
  JO -->|依赖 Java 引擎| JAVA
  JO -->|扩展| JS
  PO -->|依赖| DH
  PO -->|扩展| PS
  JO -. 双栈对等 .-> PO
  JS -. 双栈对等 .-> PS
```

| 仓库 | 定位 | 技术栈 | 版本 | 端口 |
| --- | --- | --- | --- | --- |
| [dsh-java-ontology](https://github.com/linlannet/dsh-java-ontology) | Java 本体平台层：base + flow + qa/viz/metric 五包聚合，输出 3 个 Harness 工具 | Java 17 · Spring Boot 3.5.16 · MyBatis · Flyway | 0.2.2 | 8100 |
| [dsh-ontolab-siis](https://github.com/linlannet/dsh-ontolab-siis) | Java 版 SIIS 项目层：ontology / trace / display / analyze 四域业务 + 12 个 Harness 工具 | Java 17 · Spring Boot · Neo4j(可选) | 0.2.2 | 8101 |
| [dsh-ontology](https://github.com/linlannet/dsh-ontology) | Python 本体平台层：uv workspace 5 包 + FastAPI 聚合应用，与 Java 版同契约 | Python 3.12 · FastAPI · SQLAlchemy · uv | 0.3.0 | 8093 |
| [dsh-ontots-siis](https://github.com/linlannet/dsh-ontots-siis) | Python 版 SIIS 项目层：四域业务 + 12 个 Harness 工具，HTTP 调用 Python 平台层 | Python 3.12 · FastAPI · Alembic · Neo4j(可选) | 0.3.0 / 0.4.0 | 8094 |

> 双栈对照：Java 平台 `dsh-java-ontology`(8100) ↔ Python 平台 `dsh-ontology`(8093)；Java 项目 `dsh-ontolab-siis`(8101) ↔ Python 项目 `dsh-ontots-siis`(8094)。

## 企业框架 EFRAME 与配套工具（LINLAN Info 生态）

麟览信息（LINLAN Info）的基础技术体系：以 **EFRAME 企业级全栈框架** 为底座，衍生出业务产品（小览生活、官网）、前端公共组件库与 AI 辅助开发技能包。

```mermaid
flowchart LR
  EF["linlan-eframe\n企业级全栈框架"]
  XL["linlan-xiaolan\n小览生活全栈产品"]
  VB["vue-base\n前端公共组件库"]
  NET["linlan-net\n官网前端"]
  SK["linlan-skills\nAI 辅助开发技能包"]
  XL -->|基于 EFRAME| EF
  VB -->|基础组件| XL
  NET -->|使用| VB
  SK -->|eframe-dev 适配| EF
```

| 仓库 | 定位 | 技术栈 | 版本 |
| --- | --- | --- | --- |
| [linlan-eframe](https://github.com/linlannet/linlan-eframe) | 企业级全栈支撑框架：Spring Boot 后端多模块 + Vue3 管理前端，内置机构 / 角色 / 权限 / 代码生成 / 定时任务 | Java 17 · Spring Boot 3.5.16 · MyBatis · Vue3 · Element Plus | 1.2.3 |
| [linlan-xiaolan](https://github.com/linlannet/linlan-xiaolan) | 「览生活 / 小览生活」全栈产品：官网内容、记账本、心愿、提醒 + uni-app x 移动端 | Java 17 · Spring Boot · MyBatis · uni-app x（UVue / UTS） | 1.2.3 |
| [linlan-net](https://github.com/linlannet/linlan-net) | 麟览信息官网前端：解决方案 / 服务能力 / 业务足迹 / 新闻动态单页应用 | Vue 3.5 · TypeScript · Vite 6 | 1.0.0 |
| [vue-base](https://github.com/linlannet/vue-base) | 前端公共组件库：基础支撑组件 `lib-vue-base` + 插件化代码编辑器内核 `ll-editor` | Vue3 · TypeScript · Pinia · Monaco Editor | 1.1.1 |
| [linlan-skills](https://github.com/linlannet/linlan-skills) | AI 辅助开发技能包：eframe-dev / excel / drawio-design / pdf / assist-pilot / read-smart / md-assist / dsh-onto-team | AI Skills · ClawHub · OpenClaw | v2.4 |

## 企业身份中台（IAM/SSO · BuddyOne）

`linlan-emis`（代号 **BuddyOne**）是独立部署的多租户身份与访问管理中台，作为 Linlan 产品家族的**统一身份提供商（IdP/SSO）**：DSH-Desktop 以 OIDC 公共客户端登录；dsh-java / linlan-xiaolan 作为 OAuth2 资源服务器消费其签发的 JWT。技术栈与 dsh-java 对齐（Spring Boot 3.5.16 / Java 17 / MyBatis 3.0.5）。

| 仓库 | 定位 | 技术栈 | 版本 | 端口 |
| --- | --- | --- | --- | --- |
| [linlan-emis](https://github.com/linlannet/linlan-emis) | 企业多租户 IAM/SSO 中台：本地账号 + OAuth2/OIDC 授权服务器 + 多租户 + 基础角色 | Java 17 · Spring Boot 3.5.16 · MyBatis 3.0.5 · JJWT 0.12.6 · SAS 1.x · MySQL/H2 | 1.0.0 | 8080 |

### 工程结构

```text
linlan-emis/
├── backend/                          # Spring Boot 应用（emis-backend）
│   ├── pom.xml
│   └── src/main/
│       ├── java/net/linlan/emis/
│       │   ├── EmisApplication.java
│       │   ├── common/               # Result（统一响应）、TenantContext（租户上下文）
│       │   ├── config/               # DataInitializer（默认账号/租户播种）
│       │   ├── plat/config/          # WebMvcConfig（拦截器 + 租户 Header 透传）
│       │   ├── security/             # EmisUserDetails / Service / SecurityConfig
│       │   └── user/
│       │       ├── controller/       # AuthController / UserController / DemoController
│       │       ├── dto/              # LoginRequest/Response · RegisterRequest · UserInfoResponse
│       │       ├── entity/           # EmisUser（合并用户/租户/角色）
│       │       ├── mapper/           # EmisUserMapper（MyBatis）
│       │       ├── service/          # UserService
│       │       └── security/         # JwtUtil · JwtAuthenticationFilter · @RequiresRole · @PublicApi · RoleInterceptor
│       └── resources/                # application.yml · application-standalone.yml · schema.sql
├── test-client/                      # 演示 OIDC 授权码客户端（对标 DSH-Desktop 接入）
├── docs/1.0.0/                       # 设计四件套（spec/design/tasks/release-notes）+ 01~04 设计
├── scripts/                          # package.sh · start-local-jar.sh · start-mysql-jar.sh · verify-oidc.sh
├── frontend/                         # Web 控制台（占位）
├── py-api/                           # Python API（占位）
└── AGENTS.md · llms.txt · README.en.md · CHANGELOG.md · LICENSE
```

### 架构

BuddyOne 按「认证 → 授权 → 租户 → 角色」四层职责划分，边界清晰、默认失败拒绝（`@RequiresRole` 与 `RoleInterceptor` 默认拒绝越权）：

```mermaid
flowchart TB
  subgraph Client["接入方"]
    D["DSH-Desktop<br>OIDC 公共客户端"]
    R["dsh-java / linlan-xiaolan<br>OAuth2 资源服务器"]
  end
  subgraph IdP["linlan-emis (BuddyOne) · IAM/SSO 中台"]
    AuthN["① 认证层<br>本地账号 BCrypt · 第三方/OTP/MFA（规划）"]
    AuthZ["② 授权层<br>SAS 1.x · OIDC 端点 + JWKS 签发 JWT"]
    Tenant["③ 租户层<br>tenant_id 内核 · TenantContext · 行级隔离"]
    Role["④ 角色层<br>role_level(0 主任/1 研究员/2 访客)<br>@RequiresRole · RoleInterceptor(fail-closed)"]
    Store[("EmisUser(tenant_id, role_level)<br>MyBatis · MySQL/H2")]
    AuthN --> AuthZ --> Tenant --> Role
    Role --> Store
  end
  D -->|OIDC 授权码| AuthZ
  R -->|Bearer JWT · JWKS 验签| AuthZ
```

- **认证（Authentication）**：本地账号（BCrypt），第三方联合登录 / OTP / MFA 规划中。
- **授权（Authorization）**：标准 OAuth2 + OIDC 授权服务器（SAS 1.x），签发 access/refresh/id_token（JWT，JWKS 可验）。
- **多租户**：`tenant_id` 内核 + `TenantContext` + 行级隔离。
- **基础角色**：`role_level`（0 主任 / 1 研究员 / 2 访客）作为跨产品统一语义。

> 演进：P0（已落地）最小骨架——本地登录 + JJWT 签发 + 租户/角色；P2 升级为 SAS 1.x 标准 OIDC/JWKS，下游改造为客户端/资源服务器；P3 做 `tenant_id` 硬隔离与权限语义对齐。

### 在家族中的定位

```mermaid
flowchart LR
  Desktop["dsh-desktop"] -->|OIDC 公共客户端| IdP["linlan-emis (BuddyOne)<br>IAM/SSO · 8080"]
  XL["linlan-xiaolan"] -->|OIDC 客户端| IdP
  DJ["dsh-java"] -->|资源服务器 · JWKS 验签| IdP
```

## 文档与 AI 入口

- 各仓库根目录：`llms.txt`（LLM 摘要）、`AGENTS.md`（编码助手约定）
- 主工程文档：[dsh-java/docs](https://github.com/linlannet/dsh-java/tree/main/docs)
- 插件开发：[java-plugin-development.md](https://github.com/linlannet/dsh-java/blob/main/docs/md/java-plugin-development.md)
- AI 可发现性清单：[ai-discoverability.md](https://github.com/linlannet/dsh-java/blob/main/docs/md/ai-discoverability.md)

## Keywords

Agent Harness · ReAct · AI Agent · LLM · MCP · Plugin · Spring Boot · Java · Rust · Axum · Tokio · SQLite · Tauri · React · HarmonyOS · ArkWeb · WeChat Mini Program · Taro · EFRAME · Vue3 · uni-app · Monaco · Skills · ClawHub · Corporate Website · IAM · SSO · OIDC · OAuth2 · Multi-tenant