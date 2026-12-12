# 通用工作流交接包

把米德的工作習慣帶進任何新的 Claude Code 專案。只放通用原則，不含特定專案、看板、伺服器或憑證。

## 內容

| 路徑 | 用途 | 裝到哪 |
|---|---|---|
| `claude-home/CLAUDE.md` | 使用者層原則（溝通、做事、驗收、git、Windows 環境） | `%USERPROFILE%\.claude\CLAUDE.md` |
| `claude-home/skills/debug-scaffold-first/` | 除錯底座先行 | `%USERPROFILE%\.claude\skills\` |
| `claude-home/skills/auto-run-verify/` | Auto Run 驗收 | 同上 |
| `claude-home/skills/review-handoff/` | 送驗標準與交接檔格式 | 同上 |
| `claude-home/skills/windows-powershell/` | Windows／PowerShell 7 常見坑 | 同上 |
| `claude-ai-偏好設定.txt` | 貼到 claude.ai「設定 → 個人偏好」的短規則 | 手動貼上 |
| `install.ps1` | 安裝腳本 | — |

## 安裝（每台機器各做一次）

```powershell
git clone https://github.com/GeorgeHuang/meader-workflow-kit
cd meader-workflow-kit
pwsh -File install.ps1 -WhatIf   # 先看會做什麼
pwsh -File install.ps1           # 複製安裝
```

- 已有的 `CLAUDE.md` 或同名 skill 會先改名成 `*.bak-<時間>`，不會直接蓋掉。
- `-Mode Link`：改用連結（CLAUDE.md 用 symlink，需開 Windows 開發人員模式或系統管理員；skills 用 junction）。之後 `git pull` 就生效，不用重裝。
- `Copy` 模式更新後要重跑一次。
- 裝完重開 Claude Code。在任一專案輸入 `/skills` 應看得到四個 skill。

## 優先順序

專案自己的 `CLAUDE.md`／`AGENTS.md` 跟這包衝突時，以專案為準。專案要看板、派工、特定伺服器，寫在專案那邊，不寫進這包。

## 改規則

改這個 repo 的檔案 → commit → push → 各台機器 `git pull`（Copy 模式再跑一次 `install.ps1`）。
