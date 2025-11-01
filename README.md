# Add Windsurf to Windows Context Menu

A simple PowerShell script to add **“Abrir carpeta con Windsurf”** (Open folder with Windsurf)  
to the Windows Explorer context menu for all users.

## 🧩 Features
- Works on Windows 10 and 11.
- Adds entry under `HKLM:\SOFTWARE\Classes\Directory\shell`.
- Removes entry with `-Uninstall`.
- Automatically detects Windsurf installation path.

## ⚙️ Usage

1. Download or clone this repository.
2. Open **PowerShell as Administrator**.
3. Temporarily allow scripts:
   ```powershell
   Set-ExecutionPolicy -Scope Process Bypass -Force
