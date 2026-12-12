---
name: windows-powershell
description: 在 Windows 上寫或執行 PowerShell、處理含 Windows 路徑或中文的指令時使用：PowerShell 7 的常見坑與寫法。
---

# Windows／PowerShell 常見坑

- 一律用 PowerShell 7（`pwsh`），不用 Windows PowerShell 5.1。
- 不要在 `pwsh -Command` 裡面再包一層 `pwsh -Command`；多行的程式存成 `.ps1` 再執行。
- 路徑參數用 `-LiteralPath`，避免 `[ ]` 這類字元被當成萬用字元。
- 跑完原生程式（git、編譯器等）立刻檢查 `$LASTEXITCODE`，不要只看有沒有丟例外。
- `foreach (...) { }` 區塊後面不能直接接管線；先存進變數，或改用 `ForEach-Object`。
- `ConvertFrom-Json` 會把日期字串轉成 DateTime，要比對原始字串時加 `-DateKind String`。
- `rg` 不會展開路徑裡的萬用字元，改用 `-g '<pattern>'`。
- 從 Bash 寫入含 Windows 路徑的檔案時，連續兩個反斜線會被縮成一個；改用檔案寫入工具（Write／Edit）寫。
- 中文內容寫成 UTF-8 檔，命令列參數只放 ASCII。
