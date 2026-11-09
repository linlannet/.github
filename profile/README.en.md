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

## Ontology Knowledge Engineering (Ontology Ecosystem)

The ontology knowledge engineering uses a **Java / Python dual-stack peer implementation**: both stacks share the same contract and table schema but differ in tech stack. Each stack is split into a "platform layer" (base + flow + domain capability packages) and a "project layer SIIS" (four business domains + Harness tools). The platform layer mounts 3 + 12 atomic tools via the `dsh-java` (8090) Agent.

```mermaid
flowchart LR
  Agent["dsh-java\n(Agent Harness · 8090)"]
  Agent -->|mounts 3 tools| JPlat["dsh-java-ontology\nJava platform · 8100"]
  Agent -->|mounts 12 tools| JSIIS["dsh-ontolab-siis\nJava SIIS project · 8101"]
  Agent -->|mounts 3 tools| PyPlat["dsh-ontology\nPython platform · 8093"]
  Agent -->|mounts 12 tools| PySIIS["dsh-ontots-siis\nPython SIIS project · 8094"]
  JPlat -->|same contract / same tables| JSIIS
  PyPlat -->|HTTP reuse| PySIIS
  JPlat -. dual-stack peer .-> PyPlat
  JSIIS -. dual-stack peer .-> PySIIS
```

| Repository | Positioning | Stack | Version | Port |
| --- | --- | --- | --- | --- |
| [dsh-java-ontology](https://github.com/linlannet/dsh-java-ontology) | Java ontology platform: base + flow + qa/viz/metric five packages aggregated, exposes 3 Harness tools | Java 17 · Spring Boot 3.5.16 · MyBatis · Flyway | 0.2.2 | 8100 |
| [dsh-ontolab-siis](https://github.com/linlannet/dsh-ontolab-siis) | Java SIIS project layer: ontology / trace / display / analyze four domains + 12 Harness tools | Java 17 · Spring Boot · Neo4j (optional) | 0.2.2 | 8101 |
| [dsh-ontology](https://github.com/linlannet/dsh-ontology) | Python ontology platform: uv workspace 5 packages + FastAPI aggregate app, same contract as Java | Python 3.12 · FastAPI · SQLAlchemy · uv | 0.3.0 | 8093 |
| [dsh-ontots-siis](https://github.com/linlannet/dsh-ontots-siis) | Python SIIS project layer: four domains + 12 Harness tools, calls Python platform over HTTP | Python 3.12 · FastAPI · Alembic · Neo4j (optional) | 0.3.0 / 0.4.0 | 8094 |

> Dual-stack mapping: Java platform `dsh-java-ontology`(8100) ↔ Python platform `dsh-ontology`(8093); Java project `dsh-ontolab-siis`(8101) ↔ Python project `dsh-ontots-siis`(8094).

## Enterprise Framework EFRAME & Tools (LINLAN Info Ecosystem)

LINLAN Info's foundational tech system: built on the **EFRAME enterprise full-stack framework**, extending into business products (Xiaolan Life, official website), a frontend component library and AI-assisted dev skill packs.

```mermaid
flowchart LR
  EF["linlan-eframe\nenterprise full-stack framework"]
  XL["linlan-xiaolan\nXiaolan Life full-stack product"]
  VB["vue-base\nfrontend component library"]
  NET["linlan-net\nofficial website frontend"]
  SK["linlan-skills\nAI dev skill packs"]
  XL -->|based on EFRAME| EF
  VB -->|base components| XL
  NET -->|uses| VB
  SK -->|eframe-dev adapts| EF
```

| Repository | Positioning | Stack | Version |
| --- | --- | --- | --- |
| [linlan-eframe](https://github.com/linlannet/linlan-eframe) | Enterprise full-stack framework: Spring Boot multi-module backend + Vue3 admin frontend, with org/role/permission/codegen/quartz | Java 17 · Spring Boot 3.5.8 · MyBatis · Vue3 · Element Plus | 1.2.3 |
| [linlan-xiaolan](https://github.com/linlannet/linlan-xiaolan) | "Lan Life / Xiao Lan Life" full-stack product: official content, ledger, wishes, reminders + uni-app x mobile | Java 17 · Spring Boot · MyBatis · uni-app x (UVue / UTS) | 1.2.3 |
| [linlan-net](https://github.com/linlannet/linlan-net) | LINLAN Info official website frontend: solutions / services / footprint / news SPA | Vue 3.5 · TypeScript · Vite 6 | 1.0.0 |
| [vue-base](https://github.com/linlannet/vue-base) | Frontend component library: base support `lib-vue-base` + pluggable code editor core `ll-editor` | Vue3 · TypeScript · Pinia · Monaco Editor | 1.1.1 |
| [linlan-skills](https://github.com/linlannet/linlan-skills) | AI dev skill packs: eframe-dev / excel / drawio-design / pdf / assist-pilot / read-smart / md-assist / dsh-onto-team | AI Skills · ClawHub · OpenClaw | v2.4 |

## Docs & AI Entry Points

- Every repository ships `llms.txt` (LLM summary) and `AGENTS.md` (coding-agent conventions)
- Main docs: [dsh-java/docs](https://github.com/linlannet/dsh-java/tree/main/docs)
- Plugin development: [java-plugin-development.md](https://github.com/linlannet/dsh-java/blob/main/docs/md/java-plugin-development.md)
- AI discoverability checklist: [ai-discoverability.md](https://github.com/linlannet/dsh-java/blob/main/docs/md/ai-discoverability.md)

## Keywords

Agent Harness · ReAct · AI Agent · LLM · MCP · Plugin · Spring Boot · Java · Tauri · React · HarmonyOS · ArkWeb · WeChat Mini Program · Taro · EFRAME · Vue3 · uni-app · Monaco · Skills · ClawHub · Corporate Website