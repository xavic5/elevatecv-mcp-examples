# ElevateCV AI — Official MCP & REST API v1 Examples

[![Website](https://img.shields.io/badge/Website-elevatecv--ai.com-1E3A8A)](https://elevatecv-ai.com/en/developers)
[![MCP Protocol](https://img.shields.io/badge/MCP-Streamable%20HTTP%202025--03--26-059669)](https://elevatecv-ai.com/.well-known/mcp.json)
[![OpenAPI 3.1](https://img.shields.io/badge/OpenAPI-3.1-2563EB)](https://elevatecv-ai.com/openapi.json)
[![GDPR & EU AI Act](https://img.shields.io/badge/Compliance-EU%20GDPR%20%26%20AI%20Act-0F172A)](https://elevatecv-ai.com/en/guias/ia-cribado-cvs-rgpd-eu-ai-act)
[![License: MIT](https://img.shields.io/badge/License-MIT-slate.svg)](./LICENSE)

Ready-to-use configurations, workflows, and scripts to connect **[ElevateCV AI](https://elevatecv-ai.com)**'s official **Remote MCP Server** and **REST API v1** with **Claude Desktop**, **Cursor**, **Windsurf / Antigravity**, **n8n**, **cURL**, and **Node.js**.

---

## Why ElevateCV AI MCP Server?

- **Zero local server setup:** Native Remote MCP over Streamable HTTP (`2025-03-26`) at `https://elevatecv-ai.com/api/mcp`.
- **Strict Grounding (0% fabrication):** Every candidate score (`0–100%`) and Must-Have verdict (`pass` / `partial` / `fail`) includes **verbatim CV citations**.
- **EU GDPR (2016/679) & EU AI Act Human Oversight:** Decision-support only (Art. 22 GDPR), zero public AI model training, and native **Anti-Bias Blind Mode** (`blindMode: true`) that strips PII before results reach your Hiring Manager or AI agent.
- **7 European Languages natively supported:** `es`, `en`, `ca`, `fr`, `de`, `pt`, `it`.

---

## Quickstart (2 Minutes)

### 1. Get your API Key
1. Sign in to [ElevateCV AI](https://elevatecv-ai.com/cuenta) with an **HR Business** or **Enterprise** account.
2. Open **My Account → API Keys & MCP Server** and create a private key (`ecv_live_...`).
3. Keep your key secure — keys are stored as SHA-256 hashes and can be revoked in 1 click.

### 2. Discovery Endpoints
| Resource | URL |
|---|---|
| **Remote MCP Endpoint** | `https://elevatecv-ai.com/api/mcp` |
| **MCP Discovery Manifest** | `https://elevatecv-ai.com/.well-known/mcp.json` |
| **OpenAPI 3.1 Specification** | `https://elevatecv-ai.com/openapi.json` |
| **Developer Documentation** | `https://elevatecv-ai.com/en/developers` |
| **Machine-Readable LLM Summary** | `https://elevatecv-ai.com/llms.txt` |

---

## Available MCP Tools (6)

| Tool Name | REST API Equivalent | What It Does |
|---|---|---|
| `extract_job_requirements` | `POST /api/v1/extract-requirements` | Extracts structured `companyName`, `department`, Must-Have & Nice-to-Have skills from any job posting. |
| `upsert_vacancy` | `POST /api/v1/vacancies` | Creates a new saved HR vacancy or updates an existing one (Must-Have criteria, commercial brand, Blind Mode default, GDPR retention). |
| `screen_candidate_cv` | `POST /api/v1/screen` | Scores a CV `0–100%` against a job with verbatim citations, red flags, interview questions, optional `blindMode: true`, and optional `saveToVacancyId` persistence. |
| `generate_candidate_feedback` | `POST /api/v1/feedback` | Drafts respectful, human constructive rejection emails highlighting verified strengths (never mentions AI or scores, never auto-sends). |
| `audit_resume_ats` | `POST /api/v1/ats-audit` | Runs a `0–100%` ATS compatibility audit with matched/missing skills and 0% fabrication. |
| `list_vacancies` | `GET /api/v1/vacancies` | Lists saved vacancies and optional ranked candidate shortlists honoring Blind Mode. |

**Recommended end-to-end HR pipeline:** `extract_job_requirements` → `upsert_vacancy` → `screen_candidate_cv(saveToVacancyId)` → `list_vacancies` → `generate_candidate_feedback`.

---

## Included Examples

### 1. Claude Desktop (`configs/claude_desktop_config.json`)
Copy [`configs/claude_desktop_config.json`](./configs/claude_desktop_config.json) into your Claude Desktop config file (`~/Library/Application Support/Claude/claude_desktop_config.json` on macOS or `%APPDATA%\Claude\claude_desktop_config.json` on Windows) and replace `ecv_live_YOUR_API_KEY`.

### 2. Cursor IDE (`configs/cursor_mcp.json`)
Copy [`configs/cursor_mcp.json`](./configs/cursor_mcp.json) to `.cursor/mcp.json` in your project (or `~/.cursor/mcp.json` globally) and set your API key.

### 3. Windsurf / Antigravity (`configs/windsurf_mcp.json`)
Use [`configs/windsurf_mcp.json`](./configs/windsurf_mcp.json) for clients supporting Streamable HTTP MCP directly.

### 4. n8n GDPR Blind Screening Workflow (`workflows/n8n-gdpr-blind-screening.json`)
Import [`workflows/n8n-gdpr-blind-screening.json`](./workflows/n8n-gdpr-blind-screening.json) directly into **n8n**:
1. Receives an incoming application via Webhook (ATS / Form / Email parser).
2. Calls `POST /api/v1/extract-requirements` to normalize Must-Have criteria.
3. Calls `POST /api/v1/screen` with `blindMode: true` for unbiased scoring + verbatim citations.
4. Branches automatically:
   - **`pass` / `partial`:** Prepares an anonymized Hiring Manager shortlist payload.
   - **`fail`:** Calls `POST /api/v1/feedback` to draft a warm, human rejection email for recruiter review (never auto-sends without human approval).

### 5. cURL & Node.js Scripts
```bash
export ELEVATECV_API_KEY="ecv_live_YOUR_API_KEY"

# Test MCP handshake + REST v1 endpoints via cURL
chmod +x scripts/curl-examples.sh
./scripts/curl-examples.sh

# Or run the zero-dependency Node.js 22+ MCP JSON-RPC client
node scripts/node-mcp-client.mjs
```

---

## Security & Compliance

- **Data Controller / Operator:** Ambre Solid S.L. (Barcelona, Spain · EU).
- **Privacy & GDPR:** [https://elevatecv-ai.com/privacy](https://elevatecv-ai.com/privacy)
- **Support & Enterprise Custom Integrations:** [hola@elevatecv-ai.com](mailto:hola@elevatecv-ai.com)

## License

MIT License — see [LICENSE](./LICENSE).
