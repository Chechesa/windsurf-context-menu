# Agregar Windsurf al menú contextual de Windows / Add Windsurf to Windows Context Menu

Un script de **PowerShell** que agrega la opción  
**“Abrir carpeta con Windsurf”** al menú contextual del Explorador de Windows.  
Compatible con **Windows 10 y 11**, y pensado para usuarios en español.  

This repository also includes the **English version** of the instructions below ⬇️

---

## Update Antigravity (archivo separado)

Si estas en la version/update Antigravity y quieres mantener el script original intacto, usa:

```powershell
.\Add-Antigravity-Context-Fix.ps1
```

Ruta manual:

```powershell
.\Add-Antigravity-Context-Fix.ps1 -AppPath "C:\Program Files\Antigravity\antigravity.exe"
```

Desinstalar:

```powershell
.\Add-Antigravity-Context-Fix.ps1 -Uninstall
```

---

## 🇪🇸 Instrucciones en Español

### 🧩 Características
- Añade **“Abrir carpeta con Windsurf”** al hacer clic derecho sobre una carpeta.  
- Compatible con **Windows 10 y 11**.  
- Crea las claves en `HKLM:\SOFTWARE\Classes\Directory\shell`.  
- Detecta automáticamente la instalación de `windsurf.exe`, o permite especificar una ruta manual.  
- Incluye una opción de desinstalación (`-Uninstall`).  
- Diseñado para sistemas en español, pero funcional en cualquier idioma.  
- Sin emojis ni caracteres Unicode problemáticos.

---

### ⚙️ Uso

#### 1️⃣ Ejecutar como Administrador
Abre **PowerShell como Administrador** y permite ejecutar scripts temporalmente:

```powershell
Set-ExecutionPolicy -Scope Process Bypass -Force
````

#### 2️⃣ Agregar la opción al menú contextual

Ejecuta:

```powershell
.\Add-Windsurf-Context-Fix.ps1
```

Si Windsurf está en una ubicación personalizada:

```powershell
.\Add-Windsurf-Context-Fix.ps1 -WindsurfPath "C:\Program Files\Windsurf\windsurf.exe"
```

#### 3️⃣ Eliminar la opción

Si deseas quitarla:

```powershell
.\Add-Windsurf-Context-Fix.ps1 -Uninstall
```

---

### 💡 Notas

* Si no aparece de inmediato, reinicia el **Explorador de Windows**.
* En **Windows 11**, la opción puede estar bajo **“Mostrar más opciones”**.
* La clave del registro se guarda en:

  ```
  HKLM\SOFTWARE\Classes\Directory\shell\OpenWithWindsurf
  ```

---

### 🧠 Ejemplo de salida

```
Integracion creada correctamente.
Ruta ejecutable: C:\Program Files\Windsurf\windsurf.exe
Si no aparece de inmediato, reinicia el Explorador de Windows.
```

---

### 🧰 Requisitos

* Windows 10 o 11
* PowerShell 5.1 o superior
* Permisos de administrador

---

### 🧑‍💻 Créditos

Creado por **[@Chechesa](https://github.com/Chechesa)**
para la comunidad de desarrolladores de habla hispana que usan Windsurf en Windows.

---

### 📝 Licencia

MIT License — libre para usar, modificar y compartir.

---

## 🇬🇧 English Version

### 🧩 Features

* Adds **“Abrir carpeta con Windsurf”** (Open folder with Windsurf) when right-clicking a folder.
* Works on **Windows 10 and 11**.
* Creates registry entries under `HKLM:\SOFTWARE\Classes\Directory\shell`.
* Automatically detects the Windsurf installation or accepts a custom path.
* Includes an uninstall option (`-Uninstall`).
* Default menu text is **in Spanish**, but works in any system language.
* Clean version — no emojis or Unicode parsing issues.

---

### ⚙️ How to Use

#### 1️⃣ Run as Administrator

Open **PowerShell (Administrator)** and allow temporary script execution:

```powershell
Set-ExecutionPolicy -Scope Process Bypass -Force
```

#### 2️⃣ Add context menu entry

Run:

```powershell
.\Add-Windsurf-Context-Fix.ps1
```

Or specify a custom installation path:

```powershell
.\Add-Windsurf-Context-Fix.ps1 -WindsurfPath "C:\Program Files\Windsurf\windsurf.exe"
```

#### 3️⃣ Remove context menu entry

To remove it:

```powershell
.\Add-Windsurf-Context-Fix.ps1 -Uninstall
```

---

### 💡 Notes

* If the option doesn’t appear immediately, restart **File Explorer**.
* On **Windows 11**, it may appear under **“Show more options”**.
* Registry location:

  ```
  HKLM\SOFTWARE\Classes\Directory\shell\OpenWithWindsurf
  ```

---

### 🧰 Requirements

* Windows 10 or 11
* PowerShell 5.1+
* Administrator privileges

---

### 🧑‍💻 Credits

Created by **[@Chechesa](https://github.com/Chechesa)**
to restore missing Windsurf Explorer integration for Windows users.

---

### 📝 License

MIT License — free to use, modify, and share.

---

## Antigravity Update (separate file)

If you are on the Antigravity update and want to keep the original script untouched, run:

```powershell
.\Add-Antigravity-Context-Fix.ps1
```

Custom path:

```powershell
.\Add-Antigravity-Context-Fix.ps1 -AppPath "C:\Program Files\Antigravity\antigravity.exe"
```

Remove the entry:

```powershell
.\Add-Antigravity-Context-Fix.ps1 -Uninstall
```
