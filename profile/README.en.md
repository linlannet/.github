# Linlan · DSH Java

> A self-contained Java Agent Harness ecosystem: server, plugins, desktop client, multi-platform shells and release bundle.

[中文](README.md) | English

## Repositories

| Repository | Positioning | Stack | Version |
| --- | --- | --- | --- |
| [dsh-java](https://github.com/linlannet/dsh-java) | Self-contained Agent Harness (server + web console) | Java 17 · Spring Boot 3.5.16 · Maven | 0.2.2 |
| [dsh-java-plugins](https://github.com/linlannet/dsh-java-plugins) | Java native plugins (MySQL / OceanBase / Dameng / Mall) | Java 17 · Spring Boot · SPI | 0.2.2 |
| [dsh-java-desktop](https://github.com/linlannet/dsh-java-desktop) | Desktop workbench with bundled agent runtime | Tauri 2 · React 19 · TypeScript | 0.2.2 |
| [dsh-java-mobile](https://github.com/linlannet/dsh-java-mobile) | Multi-platform shells: Android / iOS / HarmonyOS / mini-program | Tauri 2 Mobile · ArkWeb · Taro 4 | 0.1.0 |
| [dsh-java-release](https://github.com/linlannet/dsh-java-release) | Ready-to-run release bundle | Shell · Spring Boot JAR · H2/MySQL | 0.2.2 |

## Architecture

```mermaid
flowchart LR
  Desktop["dsh-java-desktop\n(Tauri 2 + React)"] -->|local/remote HTTP+SSE| Server["dsh-java\n(Agent Harness)"]
  Mobile["dsh-java-mobile\n(Tauri / ArkWeb / mini-program)"] -->|device pairing + Bearer| Server
  Server --> Plugins["dsh-java-plugins"]
  Server --> Skills["Built-in skills\n(dsh-onto-team / md-wecan / read-smart)"]
  Release["dsh-java-release"] -->|copy artifacts| Server
```

## Quick Start

```bash
git clone https://github.com/linlannet/dsh-java-release
cd dsh-java-release
./package.sh
./start-local-jar.sh
# open http://127.0.0.1:8090
```

## Highlights

- ReAct agent loop with real tool execution (files / shell / web / ask-user)
- Submit-time permission matrix plus human approval for high-risk actions
- Three extension modes: Java native, Node sidecar, MCP
- Event-sourced sessions — replayable and auditable
- One UI artifact shared by desktop, mobile, HarmonyOS and mini-program

## Docs & AI Entry Points

- Every repository ships `llms.txt` (LLM summary) and `AGENTS.md` (coding-agent conventions)
- Main docs: [dsh-java/docs](https://github.com/linlannet/dsh-java/tree/main/docs)
- Plugin development: [java-plugin-development.md](https://github.com/linlannet/dsh-java/blob/main/docs/md/java-plugin-development.md)
- AI discoverability checklist: [ai-discoverability.md](https://github.com/linlannet/dsh-java/blob/main/docs/md/ai-discoverability.md)

## Keywords

Agent Harness · ReAct · AI Agent · LLM · MCP · Plugin · Spring Boot · Java · Tauri · React · HarmonyOS · ArkWeb · WeChat Mini Program · Taro