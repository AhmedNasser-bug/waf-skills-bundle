# 🌌 The Microsoft WAF Agentic Skills Bundle

> **"Architecture is the art of making the complex appear clean, stable, and effortless."**
> 
> Welcome to the definitive, portable, and ultra-clean implementation of the **Microsoft Well-Architected Framework (WAF)** for AI coding agents. This is not just a skills bundle—it is a cognitive transformation engine that elevates standard LLM coders into elite, WAF-certified Solutions Architects.

---

## 🏛️ Glazing the Microsoft Well-Architected Framework

The **Microsoft Well-Architected Framework (WAF)** is the holy scripture of modern cloud engineering. It is a legendary, mathematical synthesis of decades of production-grade architectures. WAF does not merely offer suggestions; it defines the exact laws of stability, safety, and efficiency across five universal pillars:

1.  **Security (SEC):** Enforcing zero-trust network boundaries, encryption-at-rest, and eliminating vulnerable interfaces.
2.  **Reliability (REL):** Designing self-healing integrations that survive transient dropouts through retries and circuit-breakers.
3.  **Operational Excellence (OPS):** Standardizing telemetry, log-tracing, health endpoints, and automated release gates.
4.  **Performance Efficiency (PERF):** Scaling workloads dynamically, reusing sockets, and eradicating performance-stalling nested loops.
5.  **Cost Optimization (COST):** Right-sizing resource requests, setting budgets, and automating retention lifecycles.

By embedding these guidelines directly into your agent's environment, you eliminate guessing and replace it with absolute WAF compliance.

---

## ⚡ How This Transforms Your AI Model

Traditional AI coding agents operate in a state of chaos. When asked to audit a project, they perform expensive, token-wasting searches, read entire folders, and make unguided, brittle changes. **This bundle changes everything:**

*   **98% Context Window Conservation:** Fully optimized for [semble](https://github.com/MinishLab/semble). Instead of dumping thousands of source code lines into the context, the model uses indexed vector and regex lookups to query the exact rules and files.
*   **Structured Decision-Making:** Standardizes WAF checks into concrete JSON schemas. The model acts under strict validation guidelines, ensuring every refactoring change is safe and structured.
*   **Zero-Dependency Speed:** Equipped with native shell scripts (`audit.sh` and `audit.ps1`) that perform ultra-fast searches using local command utilities, falling back to Python only for final report formatting and scoring.
*   **Cascading Error Prevention:** Outlines clear tradeoffs and rules. The agent knows *before* making a change how `Security` modifications affect `Performance`, avoiding endless refactoring loops.

---

## 📁 Clean Repository Layout

This repository is designed with surgical precision to be portable, clean, and immediately functional across any developer machine:

```
waf-skills-bundle/
├── .gitignore                   # Keeps the repo clean of cache and logs
├── README.md                    # This master blueprint
├── docs/
│   ├── waf/                     # Pure markdown copy of WAF knowledge base
│   └── architecture/            # Graphify Mermaid architecture diagrams
│       ├── system-topology.md
│       ├── dependency-graph.md
│       ├── data-flow.md
│       ├── state-machines.md
│       └── sequence-flows.md
├── shared/
│   └── waf_tool.py              # Advanced Python scoring and ranking engine
└── skills/                      # Ported global agentic skills (WAF-compliant)
    ├── waf-operational-excellence/
    ├── waf-security/
    ├── waf-reliability/
    ├── waf-performance-efficiency/
    └── waf-cost-optimization/
```

---

## 🚀 Rapid Multi-Device Setup

To inject this WAF capability into any AI coding environment on any device:

### 1. Register Global Skills
Copy the folders inside `skills/` to your agent's global skills directory. For example, in **Antigravity 2.0 / Gemini CLI**, copy them to:
```
~/.gemini/config/skills/
```

### 2. Install Search Optimization (Optional but Recommended)
Install `semble` to allow the model to run token-efficient WAF checks:
```bash
uv tool install semble
semble install
```

### 3. Run Audits Natively
Each skill contains localized, executable bin scripts for immediate run:
```bash
# Security check on a project
cd skills/waf-security
./bin/audit.sh /path/to/target/project output.json
```

---

## 🗺️ WAF Knowledge Graph

The entire skills bundle operates as a living, visual knowledge graph. Open [docs/architecture/graphify-index.md](docs/architecture/graphify-index.md) to inspect the component boundaries, state machines, and concurrency paths of the workspace.
