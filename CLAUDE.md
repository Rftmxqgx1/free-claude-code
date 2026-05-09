IMPORTANT: Ensure you’ve thoroughly reviewed the [AGENTS.md](AGENTS.md) file before beginning any work.

**Custom Instructions:**
MANDATORY: Before responding to ANY prompt, you MUST: 1. Check all available skills. 2. Identify which skills apply to this prompt. 3. Explicitly use `Skill(skill-name)` for each applicable skill. Only then start your response. This is non‑negotiable.

# CLAUDE.md – Project‑wide configuration for Claude Code

**Purpose** – This file is read by Claude Code every time the session starts. It defines permanent, repository‑wide settings: the full catalog of installed skills, testing commands, style‑guide references, and a high‑level architecture overview. Keeping everything here ensures the AI “remembers” the environment without needing external prompts.

---

## 1. Skills included in this repo

All skill directories under the top‑level `skills/` folder are automatically available to Claude Code. The hierarchy mirrors the source repositories they originated from:

| Category | Path (relative to repo root) | Origin |
|----------|-----------------------------|--------|
| **Anthropic official skills** | `skills/anthropics/*` | https://github.com/anthropics/skills |
| **Claude API helper** | `skills/anthropics/claude-api` | Anthropic – Claude API integration |
| **Document handling** | `skills/anthropics/docx`, `skills/anthropics/pdf`, `skills/anthropics/pptx`, `skills/anthropics/xlsx` | Anthropic |
| **Design & branding** | `skills/anthropics/brand-guidelines`, `skills/anthropics/canvas-design`, `skills/anthropics/frontend-design` | Anthropic |
| **MCP builder** | `skills/anthropics/mcp-builder` | Anthropic – creates Model‑Context‑Protocol servers |
| **Web‑artifact generation** | `skills/anthropics/web-artifacts-builder` | Anthropic |
| **OpenWolf utilities** | `skills/openwolf/*` | https://github.com/cytostack/openwolf – token accounting, project map, safety checks |
| **GStack workflow** | `skills/gstack/*` | https://github.com/garrytan/gstack – sprint planning, review, ship, retro |
| **Everything‑Claude‑Code** | `skills/ecc/*` | https://github.com/affaan-m/everything-claude-code – 48 agents, 182 skills, rule set |
| **Claudectl session monitoring** | `skills/claudectl/session-monitoring` | https://github.com/mercurialsolo/claudectl – auto‑approve safe calls, dashboard |
| **Get‑Shit‑Done workflow** | `skills/get-shit-done/*` | https://github.com/gsd-build/get-shit-done – spec‑driven planning & atomic commits |
| **MCP reference servers** | `skills/mcp-servers/*` | https://github.com/modelcontextprotocol/servers – Memory, Filesystem, Git, etc. |
| **Awesome MCP server list** | `skills/awesome-mcp-servers/*` | https://github.com/punkpeye/awesome-mcp-servers – curated community servers |
| **Premium design** | `skills/premium-design/*` | Demo skill for style showcase |
| **Portless** | `skills/portless/*` | https://github.com/vercel-labs/portless – OAuth & port management |
| **Context Mode** | `skills/context-mode/*` | https://github.com/mksglu/context-mode – context switching, insight, stats |
| **Superpowers** | `skills/superpowers/*` | https://github.com/obra/superpowers – brainstorming, debugging, test‑driven development, worktrees |
| **GitNexus** | `skills/gitnexus/*` | https://github.com/abhigyanpatwari/GitNexus – Git repo exploration, impact analysis, PR review |
| **Codex Supermemory** | `skills/codex-supermemory/*` | https://github.com/supermemoryai/codex-supermemory – memory save/search/forget |
| **Multica** | `skills/multica/*` | https://github.com/multica-ai/multica – AI multi‑agent collaboration |
| **claude‑video** | `skills/external/claude-video` | https://github.com/bradautomates/claude-video – Video‑related Claude Code skill |
| **ai‑marketing‑suite** | `skills/external/*` (marketing) | https://github.com/BrianRWagner/ai-marketing-claude-code-skills – 23 marketing skills (content, social, newsletter, etc.) flattened into `skills/external/`
| **crawlee** | `skills/crawlee/*` | https://github.com/apify/crawlee – Web crawling & automation framework
| **multiautoresearch** | `skills/multiautoresearch/*` | https://github.com/burtenshaw/multiautoresearch – Multi‑agent autonomous research
| **mattpocock‑skills** | `skills/mattpocock-skills/*` | https://github.com/mattpocock/skills – Community‑contributed skill set
| **trading‑agents** | `skills/trading-agents/*` | https://github.com/TauricResearch/TradingAgents – Multi‑agent trading simulations
| **wshobson‑agents** | `skills/wshobson-agents/*` | https://github.com/wshobson/agents – Agent framework collection
| **android‑reverse‑engineering** | `skills/android-reverse-engineering/*` | https://github.com/SimoneAvogadro/android-reverse-engineering-skill – Android reverse‑engineering utilities
| **addy‑os‑skills** | `skills/addy‑os‑skills/*` | https://github.com/addyosmani/agent-skills – Performance & web‑platform agent skills
| **evo-skill** | `skills/evo‑skill/*` | https://github.com/sentient-agi/EvoSkill – Evolutionary AI skill generation
| **FCC Launcher** | `skills/fcc-launcher/*` | This repo – Manage and diagnose the proxy |

> **How Claude Code uses this:** When the session starts, Claude Code scans `skills/` and registers every `SKILL.md` it finds, making the corresponding slash‑commands instantly available.

---

## 2. Testing commands

All test suites are written with **pytest** (Python) and **bun test** (JavaScript/TypeScript). Use the following commands to run the full test matrix:

| Language | Command | Description |
|----------|---------|-------------|
| Python | `! pytest -q` | Runs all unit and integration tests under `tests/`. |
| TypeScript (Bun) | `! bun test` | Executes TS tests in `tests/` and any skill‑specific test folders. |
| Rust (if present) | `! cargo test --quiet` | Runs Rust‑based skill checks (e.g., in `claudectl`). |
| End‑to‑end (MCP) | `! mcp-runner --servers=mcp-servers --tests=tests/mcp/**/*.mcp` | Validates that each MCP server starts and responds as defined. |

> **Tip:** Add `--maxfail=1` to any command to stop on the first failure for faster feedback.

---

## 3. Style guides & linting

The repository follows a unified style across languages:

| Language | Config file | Linter |
|----------|-------------|--------|
| Python | `pyproject.toml` → `[tool.black]`, `[tool.isort]` | `black`, `isort`, `ruff` |
| JavaScript/TypeScript | `.eslintrc.js`, `prettier.config.cjs` | `eslint`, `prettier` |
| Rust | `rustfmt.toml` | `cargo fmt` |
| Go (if added) | `go.mod` | `golangci-lint` |

Run the full lint suite with:

```bash
! lint-all  # provided by the `lint-all` skill (installed under skills/ecc/lint-all)
```

The skill automatically formats files, applies imports ordering, and aborts on any style violation.

---

## 4. Architecture overview

```
repo/
│
├─ skills/                 # Top‑level skill catalog (see table above)
│   ├─ anthropics/
│   ├─ openwolf/
│   ├─ gstack/
│   ├─ ecc/
│   ├─ claudectl/
│   ├─ get‑shit‑done/
│   ├─ mcp‑servers/
│   ├─ portless/
│   ├─ context-mode/
│   ├─ superpowers/
│   ├─ gitnexus/
│   ├─ codex-supermemory/
│   ├─ multica/
│   └─ external/          # External third‑party skills (claude‑video, ai‑marketing, etc.)
│   ├─ crawlee/            # Web crawling & automation (Apify)
│   ├─ multiautoresearch/  # Autonomous multi‑agent research
│   ├─ mattpocock-skills/  # Community skill collection
│   ├─ trading-agents/     # Multi‑agent trading simulations
│   ├─ wshobson-agents/    # Agent framework collection
│   ├─ android-reverse-engineering/ # Android RE utilities
│   ├─ addy-os-skills/     # Performance & web‑platform agents
│   └─ evo-skill/          # Evolutionary AI skill generation
│
├─ agents/                # Agent definitions used by ECC & GStack
│
├─ mcp-configs/           # MCP server JSON configs (memory, git, filesystem)
│
├─ references/            # Reference clones (GSAP, Android, etc.)
│
├─ src/                   # Core source of this project (Python/TS)
│
├─ tests/                 # Test suite (pytest + bun)
│
├─ .claude/               # Runtime state, token ledger (OpenWolf)
│
└─ CLAUDE.md              # This file – read on every start
```

*Claude Code* reads `CLAUDE.md` → registers all skills → loads any `agents/` definitions → applies the **MCP** server configuration from `mcp-configs/`. The **OpenWolf** plugin monitors token usage and prevents redundant file reads, while **Claudectl** provides a local “brain” that auto‑approves safe tool calls. The **Get‑Shit‑Done** workflow supplies atomic planning phases and granular Git commits, ensuring every change is reproducible.

---

## 5. Updating this file

Whenever a new skill directory is added, or a testing/linting command changes, edit `CLAUDE.md` accordingly. Because Claude Code re‑reads this file on each session start, the AI will instantly have the latest catalog and guidance without additional prompts.

---

## 6. Additional Learning & Reference Resources

- **Developer Roadmap** – https://github.com/nilbuild/developer-roadmap – A visual guide of skills and topics for modern developers.
- **Build Your Own X** – https://github.com/codecrafters-io/build-your-own-x – Hands‑on tutorials for building core systems (databases, git, containers) from scratch.
- **Coding Interview University** – https://github.com/jwasham/coding-interview-university – Comprehensive study plan covering CS fundamentals, algorithms, and system design.
- **Awesome Design MD** – https://github.com/VoltAgent/awesome-design-md – Curated UI/UX & graphics design resources for premium front‑end work.
- **PlanetScale MCP Server** – https://github.com/planetscale/mcp-server – MCP server for managing and optimizing SQL databases via Claude.
- **Model Context Protocol Servers** – https://github.com/modelcontextprotocol/servers – Reference MCP servers (memory, git, filesystem, etc.).
- **System Design Primer** – https://github.com/donnemartin/system-design-primer – Essential reading for scaling, load balancing, and high‑level architecture.
- **Awesome Design Kits** – https://github.com/gztchan/awesome-design – UI/UX kits, typography, and inspiration for high‑end products.
- **shadcn‑ui** – https://github.com/shadcn-ui/ui – Accessible, customizable React component library.
- **Framer Motion** – https://github.com/framer/motion – Production‑ready animation library for premium UI experiences.
- **Tabler Icons** – https://github.com/tabler/tabler-icons – 5k+ SVG icons for consistent branding.
- **Docker MCP Server Docker** – https://github.com/docker/mcp-server-docker – Enables Claude to control containers, images, and volumes.
- **Awesome Self‑Hosted** – https://github.com/awesome-selfhosted/awesome-selfhosted – Directory of self‑hostable software for lean product launches.
- **Stripe Node SDK** – https://github.com/stripe/stripe-node – Reference implementation for SaaS billing and subscriptions.
- **Firecrawl MCP** – https://github.com/mendableai/firecrawl-mcp – Converts any website to clean Markdown for RAG pipelines.
- **LangChain** – https://github.com/langchain-ai/langchain – Framework for building context‑aware AI applications.
- **Dify** – https://github.com/langgenius/dify – LLM app platform simplifying RAG and workflow orchestration.
- **Chroma** – https://github.com/chroma-core/chroma – Open‑source embedding database for long‑term memory.
- **Vectara MCP Server** – https://github.com/vectara/mcp-server-vectara – Semantic search and RAG MCP server.
- **Composio** – https://github.com/composiohq/composio – Connect Claude to 1000+ external tools (GitHub, Slack, Gmail, etc.).
- **MCP Google Sheets** – https://github.com/tursics/mcp-gsheets – Sync Claude data with Google Sheets for reporting and audits.
- **claude-video** – https://github.com/bradautomates/claude-video – Video skill repository.
- **ai-marketing-claude-code-skills** – https://github.com/BrianRWagner/ai-marketing-claude-code-skills – Marketing‑focused Claude Code skills.
- **GSAP** – https://github.com/greensock/GSAP – High‑performance animation library for JavaScript.
- **Android** – https://github.com/open-android/Android – Open‑source Android project resources.
