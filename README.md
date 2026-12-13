# AI Dev Center (macOS Closed Beta)

AI Dev Center gives your coding agents (**Claude Code**, **Antigravity**, **Codex**, and **Cursor**) permanent memory, verified architecture truth, and hard engineering guardrails — paired with a native Apple Silicon Mac app.

> **Closed Beta (macOS Apple Silicon / `darwin-arm64`)**
> Access requires an invited email address. Sign in with your invited account on first launch.

---

## Install on macOS (Apple Silicon)

### Option 1: 1-Line Installer (Recommended — No Quarantine Warning)

```sh
curl -fsSL https://raw.githubusercontent.com/RunicCore/ai-dev-center/main/install-macos.sh | sh
```

What this script does:
1. Downloads the latest signed release manifest and verifies its signature.
2. Downloads the macOS Apple Silicon archive, checks its checksum, and installs `AI Dev Center.app` into `/Applications/AI Dev Center.app` (or `~/Applications/AI Dev Center.app` if `/Applications` is not writable).
3. Launch the app:
   ```sh
   open "/Applications/AI Dev Center.app"
   ```

### Option 2: Download `.dmg` Manually

1. Download `AI-Dev-Center-<version>-darwin-arm64.dmg` from [GitHub Releases](https://github.com/RunicCore/ai-dev-center/releases/latest).
2. Open the `.dmg` and drag **AI Dev Center.app** into **Applications**.
3. Because closed-beta builds are ad-hoc signed (not Apple Developer ID notarized yet), remove macOS's browser quarantine attribute before opening:
   ```sh
   xattr -dr com.apple.quarantine "/Applications/AI Dev Center.app"
   open "/Applications/AI Dev Center.app"
   ```

> **Important:** Always run AI Dev Center from `/Applications` (or `~/Applications`), not from inside a mounted `.dmg` or `Downloads`. macOS App Translocation blocks in-app auto-updates until the app is moved to `/Applications`.

---

## First Launch: Closed Beta Sign-In

1. Open **AI Dev Center.app**.
2. Click **Sign in** on the Closed Beta gate.
3. Complete sign-in in your browser using your **invited email address** (verify your email if prompted).
4. The desktop app detects your session automatically and unlocks the workspace.
   - If you signed in with a non-invited email, click **Switch Account** on the gate.

---

## 5-Minute Quick Start

1. **1-Click Connect your coding agent:**
   - Click **Connect** on the Welcome screen (or open **Settings → Coding agents**).
   - Pick **Claude Code**, **Antigravity**, **Cursor**, or **Codex**.
   - **Restart or open a new session** in your coding agent so it loads the `devcenter` MCP tools.
2. **Onboard your first repository:**
   - Open any Git folder in your coding agent and say:
     ```text
     Full onboard this project to devcenter.
     ```
   - Your repository appears automatically in AI Dev Center's sidebar.
3. **Lock your Truth & Criteria:**
   - Open the **Truth** view, confirm 3–5 **Success Criteria**, and pin your non-negotiable **Anchors**.
4. **Plan & Ship:**
   - Tell your coding agent:
     ```text
     Plan <your feature> with the team in devcenter.
     ```
   - Review the visual spec and A/B/C trade-offs in **Inbox**, click **Approve**, and let the team execute in isolated worktrees with verified Git proof.

---

## Automatic Updates

AI Dev Center checks GitHub Releases for updates automatically and verifies each update signature and checksum before installing. You can also re-run `install-macos.sh` at any time to update cleanly.

---

## Troubleshooting & Bug Reports

- **"Move AI Dev Center.app to /Applications before installing updates"**: Drag the app out of `Downloads` or the `.dmg` into `/Applications` and reopen it.
- **"AI Dev Center is damaged and can't be opened"** (after browser `.dmg` download): Run `xattr -dr com.apple.quarantine "/Applications/AI Dev Center.app"`.
- **MCP tools not visible in your coding agent**: Restart or open a new session in Claude Code / Antigravity / Cursor / Codex after clicking **Connect**, then check **Settings → Coding agents**.
- **Report bugs or share beta feedback**: Open an issue at [github.com/RunicCore/ai-dev-center/issues](https://github.com/RunicCore/ai-dev-center/issues). In the app, open **About → Copy Diagnostics** to include your version, channel, and harness status.

---

## Documentation & Legal

- [Quick-Start & User Guide](./GUIDE.md)
- [Terms of Service](./TERMS.md)
- [Privacy Policy](./PRIVACY.md)
- [License](./LICENSE)
- Website: [exprtlabs.ai](https://exprtlabs.ai) · Contact: [contact@exprtlabs.ai](mailto:contact@exprtlabs.ai)
