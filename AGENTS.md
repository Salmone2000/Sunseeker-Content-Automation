# AGENTS.md

## Cursor Cloud specific instructions

This repository is a **documentation + automation-config collection** (Chinese-language)
for the **GA4 Sunseeker EliteContent** CSV export workflow. It is NOT a conventional
software project: there is no application to build, no package manifest, no dependency
lockfile, no test suite, and no server. See `README.md` and
`ga4-sunseeker-elitecontent-export/docs/SOP-GA4-Sunseeker-EliteContent-export.md` for the
full workflow.

What's here:
- Markdown docs / SOP and a Cursor Agent Skill (`skills/.../SKILL.md`, `reference.md`).
- A Cursor Automation draft (`automation/prompt.md`, `automation/workflow.json`).
- One executable artifact: `skills/ga4-sunseeker-elitecontent-export/scripts/move-export.ps1`
  (PowerShell), which moves the newest CSV out of Downloads into a target dir and renames
  it to `GA4 Sunseeker EliteContent - {start}-{end}.csv`.

### Running / testing the only executable artifact
- The script is Windows-oriented (default paths use `D:\...` and `%USERPROFILE%\Downloads`).
  To run or smoke-test it on the Linux cloud VM, PowerShell 7 (`pwsh`) is required and you
  MUST override the path params, e.g.:
  ```bash
  pwsh -File ga4-sunseeker-elitecontent-export/skills/ga4-sunseeker-elitecontent-export/scripts/move-export.ps1 \
    -StartLabel "3月16日" -EndLabel "6月10日" \
    -TargetDir /tmp/target -DownloadsDir /tmp/Downloads -WaitSeconds 1
  ```
  `pwsh` is a system runtime (not a repo dependency) and is intentionally NOT in the update
  script; install it on demand if missing (e.g. the PowerShell `.deb` from GitHub releases).
- Validate the automation config with `jq empty .../automation/workflow.json`.

### Cannot run end-to-end on a cloud agent
- The actual GA4 export step requires the user's LOCAL Windows Chrome (logged into GA4) with
  remote debugging + the `chrome-devtools` MCP. A cloud agent cannot drive the user's
  browser, so the export itself must run as a local Cursor Agent/Automation. This is stated
  in `automation/prompt.md` ("Cloud Agent 无法直接操作你的浏览器"). Only the `move-export.ps1`
  file step is runnable in this VM (with overridden paths).
