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

## 文档与 AI 入口

- 各仓库根目录：`llms.txt`（LLM 摘要）、`AGENTS.md`（编码助手约定）
- 主工程文档：[dsh-java/docs](https://github.com/linlannet/dsh-java/tree/main/docs)
- 插件开发：[java-plugin-development.md](https://github.com/linlannet/dsh-java/blob/main/docs/md/java-plugin-development.md)
- AI 可发现性清单：[ai-discoverability.md](https://github.com/linlannet/dsh-java/blob/main/docs/md/ai-discoverability.md)

## Keywords

Agent Harness · ReAct · AI Agent · LLM · MCP · Plugin · Spring Boot · Java · Tauri · React · HarmonyOS · ArkWeb · WeChat Mini Program · Taro