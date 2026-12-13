# AI Dev Center — Quick-Start & User Guide

AI Dev Center gives your coding agents (**Claude Code**, **Antigravity**, **Cursor**, and **Codex**) persistent project memory, verified architecture truth, and deterministic engineering guardrails — paired with a native Apple Silicon Mac app.

**Your role:** Set goals, confirm 3–5 Success Criteria, pin hard Anchors, pick A/B/C trade-offs, and approve plans.  
**Your agents' role:** Scout code, write specs, implement in isolated worktrees, run tests, record verified Git proof, and keep truth up to date.

---

## Step 1 · Install, Sign In & Connect Your Agent (30 sec)

1. Install **AI Dev Center.app** using the 1-line installer or `.dmg` in [`README.md`](./README.md), then open `/Applications/AI Dev Center.app`.
2. On first launch, click **Sign in** and authenticate in your browser with your invited Closed Beta email address.
3. Open **Settings → Coding agents** (or click **Connect** on the Welcome card) and connect **Claude Code**, **Antigravity**, **Cursor**, or **Codex**.
4. **Restart or open a new session** in your coding agent so it loads the `devcenter` MCP tools and rules.

> **AI Modes:** Out of the box, AI Dev Center works with your existing coding agent at no extra API cost (and supports local models). You can also optionally connect your own AI provider API keys in **Settings** for additional automated checks.

---

## Step 2 · Onboard Any Project — Empty Folder or Existing Codebase (2 min)

Works for both a brand-new folder (e.g. `git init` + a PDF/brief) and an existing repository. Open the folder in your coding agent and say:

```text
Full onboard this project to devcenter. Read everything in this folder (requirements, PDFs, docs, or existing code), map the architecture, propose the core Product Soul facts and initial Success Criteria for my approval, and set up the project in AI Dev Center.
```

What happens automatically:
- Creates `.devcenter/` and registers the repository so it appears in AI Dev Center's sidebar.
- Maps **Components & dependency rules**, extracts your **Domain Dictionary**, and proposes initial **Product Soul** facts and **Success Criteria**.
- Asks you once to confirm the proposed Soul cards, then finishes wiring diagrams and test classification.

---

## Step 3 · Lock Your Success Criteria & Hard Anchors (2 min)

Open the **Truth** view in AI Dev Center:

- **Confirm 3–5 Success Criteria:** Measurable qualities every plan is ranked against (for example, *"Zero data loss on crash"*, *"Sub-200 ms cold load"*, *"Smallest code footprint"*).
- **Pin 3–5 Hard Anchors:** Non-negotiable architectural or product rules (for example, *"No raw SQL outside the query layer"*, *"No external runtime dependencies"*).

Agents **cannot edit or delete** your confirmed Criteria or pinned Anchors. Every future session loads them first and checks plans and code against them.

---

## Step 4 · Design, Review & Approve Plans (3 min)

Tell your coding agent what you want built:

```text
Plan <your MVP or feature> with the team in devcenter. Weigh at least 3 approaches against our project success criteria and anchors, and bring me one visual spec + plan with only real A/B/C trade-offs.
```

- Agents inspect the code, check your Anchors and Criteria, and critique their own draft before notifying you.
- One clear decision card appears in **Inbox** (and in chat) with the spec, options weighed, and real A/B/C choices.
- Pick your options and click **Approve**.

> **Small 1–2 file bug fix?** Skip full planning — just say `"Fix <bug> — track in devcenter with verify proof"`.

---

## Step 5 · Your 3-Minute Daily Cockpit

Once a plan is approved, agents build in isolated Git worktrees, run checks, and record machine-verified `verify proof:` before closing tasks. Most days you only check three views:

| View | When to Open | What You Do |
| :--- | :--- | :--- |
| **Inbox** | When the badge shows waiting items | Answer A/B/C decisions, approve plans, and review real contradicted facts. |
| **Pulse & Overview** | Start or end of day | Scan the 24-hour recap, active sprints, recent shipped commits, and any stalled loops. |
| **Truth & Map** | When steering product direction | Update Success Criteria, pin new Anchors, and inspect live architecture diagrams. |

Press **`⌘K`** anywhere to jump to any plan, task, fact, decision, or setting. Open **Plans › Done** to review recently closed sprints and shipped proof.

---

## 5 Golden Prompts Cheat Sheet

| Goal | Prompt for Your Coding Agent |
| :--- | :--- |
| **Onboard a project** | `Full onboard this project to devcenter. Read everything in this folder, map the architecture, propose core Product Soul facts and Success Criteria for my approval, and set up the project in AI Dev Center.` |
| **Plan a feature or MVP** | `Plan <feature> with the team in devcenter. Weigh at least 3 approaches against our project success criteria and anchors, and bring me one visual spec + plan with only real A/B/C trade-offs.` |
| **Audit facts & drift** | `Audit our devcenter facts against the current code, flag any drift or missing proofs, and propose fixes.` |
| **Work out open ideas** | `Review our open ideas in devcenter, verify each claim against the code, and rank the best options against our success criteria.` |
| **Simplify & cut debt** | `Check open findings and debt in devcenter for this repo and tell me what we can simplify or delete.` |

---

## Need Help?

- Install steps & troubleshooting: [`README.md`](./README.md)
- Report a bug or share beta feedback: [GitHub Issues](https://github.com/RunicCore/ai-dev-center/issues) (use **About → Copy Diagnostics** in the app)
- Legal & Privacy: [`TERMS.md`](./TERMS.md) · [`PRIVACY.md`](./PRIVACY.md) · [`LICENSE`](./LICENSE)
