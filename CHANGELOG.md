# Changelog

## [v0.1.0-beta.4] - 2026-12-26

**C4 Architecture Map, outcome-verified plans, unified agent coaching, and self-healing AI**

Introduces an interactive two-level C4 Architecture Map with a slide-over inspector, verifies plan outcomes with real proof, closes the agent coaching and upkeep loop, and hardens AI reliability and daily workflow polish.

### Highlights

- **Two-level Architecture Map & slide-over inspector**: Explore your codebase in a free 2D parent-child container layout (with a Layered toggle) powered by OrthoRoute v12, opening at a readable 68%–100% scale cleanly beside the collapsible left quick-nav under a compact 2-row top bar, with two-plane focus routing, static directional chevrons at 0% idle CPU, Direct vs All parity, balanced Isolate view, compact multi-column Standalone packing, clear tinted macOS Liquid Glass floating overlays, flicker-free slide-over Details, automatic monorepo dependency scanning, and queued agent upkeep.
- **Outcome-verified plans & automatic scorecard audits**: Adds structured outcome checks, sprint checkpoints, and post-close verification so every completed plan and claimed win is backed by real evidence.
- **Coordinated agent coaching & closed upkeep loop**: Delivers compact, budget-aware agent briefs, scoped close checks, automatic diagram and architecture drift detection, Dictionary trust controls, and one-click Health recovery so coding agents keep project knowledge fresh as they work.
- **Smarter cost guardrails, self-healing AI & clean Inbox**: Sets a safer $2/day default spend cap, recovers automatically from provider or regional model errors without locking healthy API keys, filters stale tasks out of Inbox, and lets you send coaching tips directly from Ideas.

### Fixes

- **Beta 4 reliability, truthful status & daily workflow polish**: Prevents regional model blocks from locking out working API keys and adds automatic regional geo-block fallback for embeddings, replaces false rate-limit alerts on low billing credit with a clear amber top-bar warning, excludes blocked agent tasks from Overview decision counts, eliminates Map card-click flicker and clipped titles, scrolls Truth Criteria inline, aligns Inbox approval dock buttons with the shared button system, cleans up Daily Digest and Findings wording, auto-hides completed Inbox welcome guides, migrates existing app-bundle agent symlinks cleanly, and caches update checks for instant loads.

## [v0.1.0-beta.3] - 2026-12-20

**Separate Audits & Feedback, automatic knowledge upkeep, and self-healing AI jobs**

Separates automated project audits from your explicit feedback with inline triage, keeps facts, backlog priorities, and dictionary terms fresh automatically, and makes background AI jobs recover cleanly from provider errors without getting stuck.

### Highlights

- **Separate Audits and Feedback with inline triage**: Automated project audits now live in their own Audits tab inside Findings, keeping Feedback focused on your own notes, with inline triage actions and one-click fix tasks.
- **Automatic project knowledge and backlog upkeep**: Keeps verified facts, architecture maps, protected tests, and backlog priorities up to date in the background, adds one-click review banners for proposed Dictionary terms, and verifies completed tasks and sprints before closing.
- **Self-healing background AI jobs**: Background AI jobs now isolate failing items, recover automatically from temporary provider or region errors, and resume cleanly after app updates, with clearer status in Health and Settings.

### Fixes

- **Smoother desktop responsiveness, Dictionary details, and multi-agent setups**: Improved overall desktop responsiveness and stability, fixed component details on Dictionary terms, made AI engine status more accurate, and aligned built-in agent setups for Antigravity, Cursor, and Codex across macOS and Linux.

## [v0.1.0-beta.2] - 2026-12-17

**Work 360°, instant navigation, Project Intelligence, and automatic updates**

Unified Plans, Sprints & Tasks workspaces with instant cold opens, smarter project insight, top-right account menu, automatic background update checks, and safer out-of-the-box defaults.

### Highlights

- **Work 360° unified Plans, Sprints & Tasks workspaces**: Navigate effortlessly across active plans, sprint boards, backlog lanes, a Docked Task Inspector drawer, and full-page Task Lineage without losing detail.
- **Instant navigation & faster macOS response**: Opening Sprints is over 10x faster, navigation hangs are gone, and clicks on macOS respond almost instantly.
- **Project Intelligence across Overview, Tasks, Decisions & Evolution**: Surfaces drifted facts, top blockers, downstream unlock counts, and plain-language health signals without digging through files.
- **Automatic background update checks & topbar badge**: Checks silently after launch and every 6 hours, showing a subtle update pill with one-click signed installation when a newer build is ready.
- **Top-right user profile badge & account menu**: Quickly switch theme, language, keyboard shortcuts, or accounts and sign out from one clean top-right menu.
- **Lifecycle AI gate & spend controls**: Choose Advisory, Enforced, or Off for automated plan/sprint checks, override blocks in one click, and cap daily AI spending.
- **One-click redacted diagnostic export for bug reports**: Bundle scrubbed logs, app version, and environment details into a shareable diagnostic archive so reporting issues is fast and safe.
- **Clearer Project sidebar, highlighted Success Criteria & setup attention badges**: Refreshed sidebar hierarchy, scannable Success Criteria cards, and clear setup badges so you can see what needs attention at a glance.

### Turned on by default

- **Online package checks**: Checks public registries for outdated packages and security advisories during upkeep. Turn off anytime in Checks.
- **Plan scope & second-reviewer gates**: Tasks, sprints, and plans require clear file boundaries and reviewer sign-off by default, catching drift early. Adjust anytime in Reviews.
- **Smarter search & $2/day starter cap for new paid keys**: Search expands dictionary aliases and boosts open work automatically. Adding a new paid API key sets a $2/day starter cap so paid models work right away.

### Optional — opt in when ready

- **Learn from coding-agent chats**: Off by default for privacy. Turn on in AI Engine Settings to spot repeated mistakes from agent chats (secrets are scrubbed locally before any AI call).
- **Paid AI models stay paused when your cap is $0**: Existing $0 caps stay paused so paid keys never spend unexpectedly. Raise the daily cap in AI mode whenever you want paid models active.

### Fixes

- **Automatic AI model recovery & Workspace Inbox alerts**: Detects deprecated or unavailable provider models automatically, switches to a healthy fallback, and notifies Workspace Inbox.
- **Reliable Verify Now action**: Manual fact verification now resets paused checks, shows live verification progress, and reports clear errors instead of stalling silently.
- **Roomier note limits & automatic agent integration sync**: Gives coding agents more room for longer titles and notes, and keeps installed agent integrations synced automatically across app updates.
- **Smaller macOS downloads & macOS 14+ support**: Reduced macOS installer download size and improved compatibility across macOS Sonoma and Sequoia.
- **More reliable AI decision reviews**: Improved how AI decision reviews handle varied model responses so verdicts stay structured and reliable.
- **Isolated file previews, stronger agent guardrails, and native macOS notifications**: File previews now run in an isolated sandbox, agent safety checks are stricter, and desktop alerts use native macOS notifications.

## [v0.1.0-beta.1] - 2026-12-13

**Closed Beta launch**

Initial Closed Beta desktop release with shared project truth, bounded planning, coding-agent integrations, and signed macOS updates.

### Highlights

- **Shared Project Truth, Plans & Sprints**: Track verified project facts, architectural criteria, decisions, and bounded work plans in one local workspace.
- **Multi-agent MCP setup & flexible AI engine**: One-click setup for Claude Code, Antigravity, Codex, and Cursor alongside local models, free tiers, or your own API keys.
- **Verified signed updates & Closed Beta sign-in**: Cryptographically verified in-app updates and local diagnostics export for beta feedback.
