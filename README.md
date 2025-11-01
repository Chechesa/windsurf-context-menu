# Add Windsurf to Windows Context Menu

A simple PowerShell script to add **“Abrir carpeta con Windsurf”** (Open folder with Windsurf)  
to the Windows Explorer context menu for all users.

---

## 🧩 Features
- Adds **“Abrir carpeta con Windsurf”** when right-clicking any folder.  
- Works on **Windows 10** and **Windows 11**.  
- Creates entries under `HKLM:\SOFTWARE\Classes\Directory\shell`.  
- Supports **automatic or manual detection** of `windsurf.exe`.  
- Includes **uninstall option**.  
- Compatible with both user and system installations of Windsurf.  
- Clean version — no emojis or Unicode issues (avoids PowerShell parsing errors).

---

## ⚙️ Usage

### 1️⃣ Run as Administrator
Open **PowerShell (Administrator)** and allow temporary script execution:

```powershell
Set-ExecutionPolicy -Scope Process Bypass -Force
````

### 2️⃣ Add context menu entry

Run:

```powershell
.\Add-Windsurf-Context-Fix.ps1
```

If your Windsurf is installed in a custom path, specify it manually:

```powershell
.\Add-Windsurf-Context-Fix.ps1 -WindsurfPath "C:\Program Files\Windsurf\windsurf.exe"
```

### 3️⃣ Remove context menu entry

If you ever want to remove it:

```powershell
.\Add-Windsurf-Context-Fix.ps1 -Uninstall
```

---

## 💡 Notes

* After installation, **restart File Explorer** if the option doesn’t appear right away.
* On **Windows 11**, the option may appear under **“Show more options”**.
* You can verify the registry entry at:

  ```
  HKLM\SOFTWARE\Classes\Directory\shell\OpenWithWindsurf
  ```

---

## 🧠 Example Output

When executed successfully:

```
Integración creada correctamente.
Ruta ejecutable: C:\Program Files\Windsurf\windsurf.exe
Si no aparece de inmediato, reinicia el Explorador de Windows.
```

---

## 🧰 System Requirements

* Windows 10 or 11
* PowerShell 5.1+ (included by default)
* Administrator privileges

---

## 🧑‍💻 Credits

Script and documentation by **[@Chechesa](https://github.com/Chechesa)**.
Created to fix missing Windsurf Explorer integration and help the developer community.

---

## 📝 License

MIT License — free to use, modify and share.

