# Changelog

## [v0.1.0-beta.2] - 2026-12-17

**Work 360°, instant navigation, Project Intelligence, and automatic updates**

Unified Plans, Sprints & Tasks workspaces with instant cold opens, smarter project insight, top-right account menu, automatic background update checks, and safer out-of-the-box defaults.

### Highlights

- **Work 360° unified Plans, Sprints & Tasks workspaces**: Navigate effortlessly across active plans, sprint boards, backlog lanes, a Docked Task Inspector drawer, and full-page Task Lineage without losing detail.
- **Zero-caching cold-open speed & instant macOS clicks**: Cut Sprints cold-open payload by 92% (11.5x faster), removed pre-commit redirect hangs, and fixed a native macOS event-loop wakeup delay so clicks settle in under 15 ms.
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
- **Reliable Truth Verify Now action**: Manual fact verification now clears prior stop-guards, shows live verification progress, and reports clear errors instead of stalling silently.
- **Roomier agent write limits & automatic plugin upgrade sync**: Relaxed title, detail, anchor, and note limits for coding agents and fixed automatic plugin and harness syncing across app upgrades.
- **Smaller macOS DMG & macOS 14+ compatibility**: Switched macOS DMG builds to ULFO compression and targeted macOS 14.0+ on both the app and CLI binaries for broad Sonoma/Sequoia compatibility.
- **Hardened Claude Question Judge prompt template & verdict parser**: Tightened the Question Judge prompt template and verdict parsing so responses stay structured and reliable under varied model outputs.
- **Sandboxed asset viewer, hardened security & agent hooks, and native macOS notifications**: Isolated asset previews inside a strict sandbox, hardened agent work-gate and stop hooks, and switched macOS desktop alerts to native notifications.

## [v0.1.0-beta.1] - 2026-12-13

**Closed Beta launch**

Initial Closed Beta desktop release with shared project truth, bounded planning, coding-agent integrations, and signed macOS updates.

### Highlights

- **Shared Project Truth, Plans & Sprints**: Track verified project facts, architectural criteria, decisions, and bounded work plans in one local workspace.
- **Multi-agent MCP setup & flexible AI engine**: One-click setup for Claude Code, Antigravity, Codex, and Cursor alongside local models, free tiers, or your own API keys.
- **Signed Ed25519 updates & Closed Beta sign-in**: Cryptographically verified in-app updates and local diagnostics export for beta feedback.
