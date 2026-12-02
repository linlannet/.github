# Linlan · DSH JAVA/RUST · Desktop · Mobile · EFRAME · EMIS

> An Agent Harness ecosystem built on **two independent engine backends (Java + Rust)**: each engine runs standalone, clients connect to either on demand, with plugins, skills and release bundles.

[中文](README.md) | English

## Repositories

| Repository | Positioning | Stack | Version |
| --- | --- | --- | --- |
| [dsh-java](https://github.com/linlannet/dsh-java) | **Java engine backend**: self-contained Agent Harness (server + web console) | Java 17 · Spring Boot 3.5.16 · Maven | 0.2.3 |
| [dsh-rust](https://github.com/linlannet/dsh-rust) | **Rust engine backend**: self-contained Agent Harness (HTTP/SSE + ReAct + SQLite replay) | Rust 1.85 · Edition 2024 · Axum 0.8 · Tokio · rusqlite | 0.2.3 |
| [dsh-desktop](https://github.com/linlannet/dsh-desktop) | Desktop workbench (optional Java / Rust engine, bundled agent runtime) | Tauri 2 · React 19 · TypeScript | 0.2.3 |
| [dsh-mobile](https://github.com/linlannet/dsh-mobile) | Multi-platform shells: Android / iOS / HarmonyOS / mini-program | Tauri 2 Mobile · ArkWeb · Taro 4 | 0.2.2 |
| [dsh-java-plugins](https://github.com/linlannet/dsh-java-plugins) | Java native plugins (MySQL / OceanBase / Dameng / Mall) | Java 17 · Spring Boot · SPI | 0.2.2 |
| [dsh-java-release](https://github.com/linlannet/dsh-java-release) | Ready-to-run release bundle | Shell · Spring Boot JAR · H2/MySQL | 0.2.2 |

## Recent Updates & In Progress (2026-12)

**Released / landed**

- **dsh-desktop 0.2.3**: connector account authorization & diagnostics (aligned with dsh-java `ConnectorController`), EMIS enterprise OIDC login (PKCE + JWKS), session persistence across restarts; agent runtime supports **Java / Rust dual-engine selection** (Java JAR by default, `DSH_AGENT_RUNTIME=rust` switches to the independent Rust engine sidecar); `dsh://` deep links end-to-end; unified pure-LL logo with squircle Dock background; cross-platform CI (Windows/Linux/macOS signing branches); single icon-derivation rule across all platforms
- **dsh-java 0.2.3** (Java engine backend): connector controller & account system, OIDC resource server; Spring Boot 3.5.16 baseline; runs standalone
- **dsh-rust 0.2.3** (Rust engine backend): HTTP/SSE + ReAct + SQLite replay; same contract as the Java engine but **independently implemented and deployed**, runnable on its own or connectable from desktop via `DSH_AGENT_RUNTIME=rust`
- **dsh-mobile 0.2.2**: multi-platform shells consume a single desktop H5 artifact; iOS offline build script (`scripts/ios-build-offline.sh`) handles simulator builds without network or a Developer Team

**In progress (working tree, unreleased)**

- **Mobile UI (mobile shell, React artifact hosted by dsh-desktop)**: iOS / App Store-style redesign — large title with inline settings icon, Discover page as grouped rows (My Files / Digital Humans / Skills / Connectors), Projects entry temporarily removed from the bottom tab bar, settings rows switched from Chinese glyphs to Apple SF Symbols-style linear SVG icons; composer redesigned as a large rounded card (placeholder "Message or hold to speak…", ＋ / model chip / microphone / purple voice button); fixed the settings back-loop and the dead sub-section navigation
- **Mobile H5 delivery chain**: `dsh-desktop npm run build` → `dsh-mobile npm run h5:meta` → `npm run deploy:h5` (matching content_hash across `h5-dist/` + `harmony/rawfile/h5/`) → rebuild the mobile app to embed the new UI

## Architecture

```mermaid
flowchart TB
  Desktop["dsh-desktop\n(Tauri 2 + React)"]
  Mobile["dsh-mobile\n(Tauri / ArkWeb / mini-program)"]
  subgraph E["Agent Harness dual engines (independent backends, each runnable standalone)"]
    Java["dsh-java\nJava engine · 8090\nSpring Boot + web console"]
    Rust["dsh-rust\nRust engine · 8090\nAxum + Tokio + SQLite"]
  end
  Desktop -->|default Java JAR / remote HTTP+SSE| Java
  Desktop -->|DSH_AGENT_RUNTIME=rust · sidecar| Rust
  Mobile -->|device pairing + Bearer| Java
  Mobile -. optional .-> Rust
  Java --> Plugins["dsh-java-plugins"]
  Java --> Skills["Built-in skills\n(dsh-onto-team / md-wecan / read-smart)"]
  Release["dsh-java-release"] -->|copy artifacts| Java
  Java <-. same contract · independent implementation .-> Rust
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
- **Dual-engine independent Harness backends**: Java (`dsh-java`) and Rust (`dsh-rust`) each run and deploy standalone — same contract, two selectable engines, not a master/slave or port relationship

## Ontology Knowledge Engineering (Ontology Ecosystem)

Ontology knowledge engineering uses **deepseek-harness** as a reference baseline; the DSH family itself runs on **two independent engine backends — Java (`dsh-java`) and Rust (`dsh-rust`)** — which are not ports or subordinates but standalone Agent Harnesses sharing one tool contract. `dsh-ontology` (Python) is the Python implementation of deepseek-harness. On top sit the ontology stacks: `dsh-java-ontology` (Java platform, depends on the Java engine `dsh-java`) extends `dsh-ontolab-siis` (Java SIIS); `dsh-ontology` (Python platform, depends on deepseek-harness) extends `dsh-ontots-siis` (Python SIIS). Java and Python stacks are dual-stack peers — same contract, same tables.

```mermaid
flowchart TB
  DH["deepseek-harness<br>(reference baseline · Python)"]
  JAVA["dsh-java<br>Java engine backend · standalone"]
  RUST["dsh-rust<br>Rust engine backend · standalone"]
  JO["dsh-java-ontology<br>Java platform · 8100"]
  JS["dsh-ontolab-siis<br>Java SIIS project · 8101"]
  PO["dsh-ontology<br>Python platform · 8093"]
  PS["dsh-ontots-siis<br>Python SIIS project · 8094"]
  JAVA -. same-contract dual engines .-> RUST
  DH -. Python implementation .-> PO
  JO -->|depends on Java engine| JAVA
  JO -->|extends| JS
  PO -->|depends on| DH
  PO -->|extends| PS
  JO -. dual-stack peer .-> PO
  JS -. dual-stack peer .-> PS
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
| [linlan-eframe](https://github.com/linlannet/linlan-eframe) | Enterprise full-stack framework: Spring Boot multi-module backend + Vue3 admin frontend, with org/role/permission/codegen/quartz | Java 17 · Spring Boot 3.5.16 · MyBatis · Vue3 · Element Plus | 1.2.3 |
| [linlan-xiaolan](https://github.com/linlannet/linlan-xiaolan) | "Lan Life / Xiao Lan Life" full-stack product: official content, ledger, wishes, reminders + uni-app x mobile | Java 17 · Spring Boot · MyBatis · uni-app x (UVue / UTS) | 1.2.3 |
| [linlan-net](https://github.com/linlannet/linlan-net) | LINLAN Info official website frontend: solutions / services / footprint / news SPA | Vue 3.5 · TypeScript · Vite 6 | 1.0.0 |
| [vue-base](https://github.com/linlannet/vue-base) | Frontend component library: base support `lib-vue-base` + pluggable code editor core `ll-editor` | Vue3 · TypeScript · Pinia · Monaco Editor | 1.1.1 |
| [linlan-skills](https://github.com/linlannet/linlan-skills) | AI dev skill packs: eframe-dev / excel / drawio-design / pdf / assist-pilot / read-smart / md-assist / dsh-onto-team | AI Skills · ClawHub · OpenClaw | v2.4 |

## Enterprise Identity Platform (IAM/SSO · BuddyOne)

`linlan-emis` (codename **BuddyOne**) is a standalone multi-tenant identity and access management platform — the **unified identity provider (IdP/SSO)** for the Linlan family: DSH-Desktop logs in as an OIDC public client; dsh-java / linlan-xiaolan act as OAuth2 resource servers consuming its JWTs. Its stack aligns with dsh-java (Spring Boot 3.5.16 / Java 17 / MyBatis 3.0.5).

| Repository | Positioning | Stack | Version | Port |
| --- | --- | --- | --- | --- |
| [linlan-emis](https://github.com/linlannet/linlan-emis) | Enterprise multi-tenant IAM/SSO: local accounts + OAuth2/OIDC authorization server + multi-tenancy + basic roles | Java 17 · Spring Boot 3.5.16 · MyBatis 3.0.5 · JJWT 0.12.6 · SAS 1.x · MySQL/H2 | 1.0.0 | 8080 |

### Project Structure

```text
linlan-emis/
├── backend/                          # Spring Boot app (emis-backend)
│   ├── pom.xml
│   └── src/main/
│       ├── java/net/linlan/emis/
│       │   ├── EmisApplication.java
│       │   ├── common/               # Result (unified response), TenantContext (tenant context)
│       │   ├── config/               # DataInitializer (default accounts/tenant seed)
│       │   ├── plat/config/          # WebMvcConfig (interceptor + tenant header passthrough)
│       │   ├── security/             # EmisUserDetails / Service / SecurityConfig
│       │   └── user/
│       │       ├── controller/       # AuthController / UserController / DemoController
│       │       ├── dto/              # LoginRequest/Response · RegisterRequest · UserInfoResponse
│       │       ├── entity/           # EmisUser (merged user/tenant/role)
│       │       ├── mapper/           # EmisUserMapper (MyBatis)
│       │       ├── service/          # UserService
│       │       └── security/         # JwtUtil · JwtAuthenticationFilter · @RequiresRole · @PublicApi · RoleInterceptor
│       └── resources/                # application.yml · application-standalone.yml · schema.sql
├── test-client/                      # Demo OIDC authorization-code client (reference for DSH-Desktop)
├── docs/1.0.0/                       # Design set (spec/design/tasks/release-notes) + 01~04 design
├── scripts/                          # package.sh · start-local-jar.sh · start-mysql-jar.sh · verify-oidc.sh
├── frontend/                         # Web console (placeholder)
├── py-api/                           # Python API (placeholder)
└── AGENTS.md · llms.txt · README.en.md · CHANGELOG.md · LICENSE
```

### Architecture

BuddyOne is split into four clean responsibility layers — Authentication → Authorization → Tenant → Role — with fail-closed defaults (`@RequiresRole` and `RoleInterceptor` deny by default):

```mermaid
flowchart TB
  subgraph Client["Consumers"]
    D["DSH-Desktop<br>OIDC public client"]
    R["dsh-java / linlan-xiaolan<br>OAuth2 resource server"]
  end
  subgraph IdP["linlan-emis (BuddyOne) · IAM/SSO platform"]
    AuthN["① AuthN layer<br>local BCrypt accounts · social/OTP/MFA (planned)"]
    AuthZ["② AuthZ layer<br>SAS 1.x · OIDC endpoints + JWKS-signed JWT"]
    Tenant["③ Tenant layer<br>tenant_id core · TenantContext · row-level isolation"]
    Role["④ Role layer<br>role_level(0 lead/1 researcher/2 guest)<br>@RequiresRole · RoleInterceptor(fail-closed)"]
    Store[("EmisUser(tenant_id, role_level)<br>MyBatis · MySQL/H2")]
    AuthN --> AuthZ --> Tenant --> Role
    Role --> Store
  end
  D -->|OIDC auth code| AuthZ
  R -->|Bearer JWT · JWKS verify| AuthZ
```

- **Authentication**: local accounts (BCrypt); social login / OTP / MFA planned.
- **Authorization**: standard OAuth2 + OIDC authorization server (SAS 1.x) issuing access/refresh/id_token (JWT, JWKS-verifiable).
- **Multi-tenancy**: `tenant_id` core + `TenantContext` + row-level isolation.
- **Basic roles**: `role_level` (0 lead / 1 researcher / 2 guest) as cross-product unified semantics.

> Evolution: P0 (done) minimal skeleton — local login + JJWT + tenant/role; P2 upgrades to standard SAS 1.x OIDC/JWKS and refactors downstream into clients/resource servers; P3 hard-isolates `tenant_id` and aligns permission semantics.

### Positioning in the Family

```mermaid
flowchart LR
  Desktop["dsh-desktop"] -->|OIDC public client| IdP["linlan-emis (BuddyOne)<br>IAM/SSO · 8080"]
  XL["linlan-xiaolan"] -->|OIDC client| IdP
  DJ["dsh-java"] -->|resource server · JWKS verify| IdP
```

## Docs & AI Entry Points

- Every repository ships `llms.txt` (LLM summary) and `AGENTS.md` (coding-agent conventions)
- Main docs: [dsh-java/docs](https://github.com/linlannet/dsh-java/tree/main/docs)
- Plugin development: [java-plugin-development.md](https://github.com/linlannet/dsh-java/blob/main/docs/md/java-plugin-development.md)
- AI discoverability checklist: [ai-discoverability.md](https://github.com/linlannet/dsh-java/blob/main/docs/md/ai-discoverability.md)

## Keywords

Agent Harness · ReAct · AI Agent · LLM · MCP · Plugin · Spring Boot · Java · Rust · Axum · Tokio · SQLite · Tauri · React · HarmonyOS · ArkWeb · WeChat Mini Program · Taro · EFRAME · Vue3 · uni-app · Monaco · Skills · ClawHub · Corporate Website · IAM · SSO · OIDC · OAuth2 · Multi-tenant