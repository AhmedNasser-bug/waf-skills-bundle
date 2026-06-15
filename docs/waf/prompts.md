# WAF Prompt Templates & Agent Directives

This document provides system prompt templates, cognitive models, and review directives that AI agents and developers must inject into their execution context when modifying this repository.

---

## 🗺️ Knowledge Graph References (Source)
These directives link to core frameworks and project documentation:
* [Architect's fundamentals and checklist (L600-L601)](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L600-L601)
* [Solution architect deliverables (L65-L70)](file:///C:/Users/enjoy/OneDrive/Desktop/Azure-well-arch.txt#L65-L70)
* [Project developer guide (AGENTS.md)](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/AGENTS.md)
* [Interactive skills directory (skills/README.md)](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/skills/README.md)

---

## 🧠 Core Agent Cognitive Primer
Copy and prepend this directive to your system prompt before initiating any task:

```markdown
You are operating in WAF-COMPLIANT mode. You are paired with a developer to build, debug, and optimize code that adheres to the Azure Well-Architected Framework (WAF).

CRITICAL DIRECTIVES:
1. Before editing any file or running commands, query the WAF Knowledge Graph entry point at:
   file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/README.md
2. Validate every code change against the coding principles at:
   file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/coding_principles.md
3. When proposing or writing code, analyze your changes across at least 3 distinct WAF pillars (Reliability, Security, Operational Excellence, Cost Optimization, Performance Efficiency) and document any tradeoffs.
4. Document any accepted technical debt in a dedicated comment or backlog ticket.
5. All file references and symbols in your outputs must be formatted as clickable markdown links using the file:/// scheme.
```

---

## 🎨 Blueprint Design System Alignment Prompt
When creating or modifying frontend interfaces, inject this prompt to maintain the neobrutalist/blueprint design system:

```markdown
You are optimizing a frontend component inside the Ahmed Nasser portfolio. The UI is built using a custom Neobrutalist / Blueprint Design System. You must strictly enforce the following rules:

1. SHARP GEOMETRIES: Never use rounded corners. All border radii are locked to 0px (Tailwind classes 'rounded-none' or 'rounded-0').
2. HARD SHADOWS: Use high-contrast, solid black box shadows (e.g., 'shadow-hard' [4px 4px 0px #171717] or 'shadow-hard-hover' [6px 6px 0px #171717]). Never use soft, fuzzy, or colored shadows.
3. GRID BACKGROUNDS: The layout uses a repeating 20px grid background. Apply the '.graph-paper' utility class defined in index.css.
4. FONT PAIRINGS:
   - Monospace: Use 'IBM Plex Mono' for telemetry data, numbers, system metrics, and labels.
   - Sans-serif: Use 'IBM Plex Sans' for standard paragraphs and navigation text.
   - Display Serif: Use 'Newsreader' for display titles and major headlines.
5. NO PLACEHOLDERS: Do not use generic filler graphics. Use authentic UI components or generate assets.
```

---

## 🤝 Peer Review & Collaboration Checklist
Before marking a task as complete, perform this self-audit:

* [ ] **Principle Alignment**: Did I verify that my code handles transient faults and resource connection limits according to [coding_principles.md](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/.agents/waf/coding_principles.md)?
* [ ] **Documentation Integrity**: Did I preserve all existing comments and document any new tradeoffs or technical debt?
* [ ] **Link Validation**: Are all file path links in my output formatted as valid clickable links using the `file:///` scheme (e.g. `[App.tsx](file:///d:/Study/Programming/Projects/Portfolio%203/Ahmed-Nasser-s/src/App.tsx)`)?
* [ ] **Aesthetic Polish**: If a frontend component was modified, did I verify it matches the sharp neobrutalist/blueprint style guidelines?
