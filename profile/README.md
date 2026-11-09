# Linlan · DSH Java

> 一套可独立运行的 Java Agent Harness 生态：服务端、插件、桌面端、多端壳与发行包。

[中文](./README.md) | [English](README.en.md)

## 工程一览

| 仓库 | 定位 | 技术栈 | 版本 |
| --- | --- | --- | --- |
| [dsh-java](https://github.com/linlannet/dsh-java) | 可独立运行的 Agent Harness（服务端 + Web 控制台） | Java 17 · Spring Boot 3.5.16 · Maven | 0.2.2 |
| [dsh-java-plugins](https://github.com/linlannet/dsh-java-plugins) | Java 原生插件集合（MySQL / OceanBase / Dameng / Mall） | Java 17 · Spring Boot · SPI | 0.2.2 |
| [dsh-java-desktop](https://github.com/linlannet/dsh-java-desktop) | 桌面工作台（内置 Agent Runtime） | Tauri 2 · React 19 · TypeScript | 0.2.2 |
| [dsh-java-mobile](https://github.com/linlannet/dsh-java-mobile) | Android / iOS / HarmonyOS / 小程序多端壳 | Tauri 2 Mobile · ArkWeb · Taro 4 | 0.1.0 |
| [dsh-java-release](https://github.com/linlannet/dsh-java-release) | 可直接运行/发布的发行包 | Shell · Spring Boot JAR · H2/MySQL | 0.2.2 |

## 架构关系

```mermaid
flowchart LR
  Desktop["dsh-java-desktop\n(Tauri 2 + React)"] -->|内嵌/远程 HTTP+SSE| Server["dsh-java\n(Agent Harness)"]
  Mobile["dsh-java-mobile\n(Tauri / ArkWeb / 小程序)"] -->|设备配对 + Bearer| Server
  Server --> Plugins["dsh-java-plugins"]
  Server --> Skills["内置 Skills\n(dsh-onto-team / md-wecan / read-smart)"]
  Release["dsh-java-release"] -->|拷贝构件| Server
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

## 本体知识工程（Ontology 生态）

本体知识工程采用 **Java / Python 双栈对等实现**：两栈同契约、同表结构、不同技术栈。每栈分「平台层」（base + flow + 领域能力包）与「项目层 SIIS」（四域业务 + Harness 工具），平台层经 `dsh-java`（8090）的 Agent 挂载 3 + 12 个原子工具。

```mermaid
flowchart LR
  Agent["dsh-java\n(Agent Harness · 8090)"]
  Agent -->|挂载 3 工具| JPlat["dsh-java-ontology\nJava 平台层 · 8100"]
  Agent -->|挂载 12 工具| JSIIS["dsh-ontolab-siis\nJava SIIS 项目层 · 8101"]
  Agent -->|挂载 3 工具| PyPlat["dsh-ontology\nPython 平台层 · 8093"]
  Agent -->|挂载 12 工具| PySIIS["dsh-ontots-siis\nPython SIIS 项目层 · 8094"]
  JPlat -->|同契约 / 同表| JSIIS
  PyPlat -->|HTTP 复用| PySIIS
  JPlat -. 双栈对等 .-> PyPlat
  JSIIS -. 双栈对等 .-> PySIIS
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
| [linlan-eframe](https://github.com/linlannet/linlan-eframe) | 企业级全栈支撑框架：Spring Boot 后端多模块 + Vue3 管理前端，内置机构 / 角色 / 权限 / 代码生成 / 定时任务 | Java 17 · Spring Boot 3.5.8 · MyBatis · Vue3 · Element Plus | 1.2.3 |
| [linlan-xiaolan](https://github.com/linlannet/linlan-xiaolan) | 「览生活 / 小览生活」全栈产品：官网内容、记账本、心愿、提醒 + uni-app x 移动端 | Java 17 · Spring Boot · MyBatis · uni-app x（UVue / UTS） | 1.2.3 |
| [linlan-net](https://github.com/linlannet/linlan-net) | 麟览信息官网前端：解决方案 / 服务能力 / 业务足迹 / 新闻动态单页应用 | Vue 3.5 · TypeScript · Vite 6 | 1.0.0 |
| [vue-base](https://github.com/linlannet/vue-base) | 前端公共组件库：基础支撑组件 `lib-vue-base` + 插件化代码编辑器内核 `ll-editor` | Vue3 · TypeScript · Pinia · Monaco Editor | 1.1.1 |
| [linlan-skills](https://github.com/linlannet/linlan-skills) | AI 辅助开发技能包：eframe-dev / excel / drawio-design / pdf / assist-pilot / read-smart / md-assist / dsh-onto-team | AI Skills · ClawHub · OpenClaw | v2.4 |

## 文档与 AI 入口

- 各仓库根目录：`llms.txt`（LLM 摘要）、`AGENTS.md`（编码助手约定）
- 主工程文档：[dsh-java/docs](https://github.com/linlannet/dsh-java/tree/main/docs)
- 插件开发：[java-plugin-development.md](https://github.com/linlannet/dsh-java/blob/main/docs/md/java-plugin-development.md)
- AI 可发现性清单：[ai-discoverability.md](https://github.com/linlannet/dsh-java/blob/main/docs/md/ai-discoverability.md)

## Keywords

Agent Harness · ReAct · AI Agent · LLM · MCP · Plugin · Spring Boot · Java · Tauri · React · HarmonyOS · ArkWeb · WeChat Mini Program · Taro · EFRAME · Vue3 · uni-app · Monaco · Skills · ClawHub · Corporate Website