# Add-Windsurf-Context-Fix.ps1
# Corrige el registro duplicado y añade el menú contextual de Windsurf para carpetas.
# Ejecutar como Administrador. Usa -Uninstall para quitarlo.

param(
    [switch]$Uninstall,
    [string]$WindsurfPath
)

function Test-IsAdmin {
    $wi = [Security.Principal.WindowsIdentity]::GetCurrent()
    $wp = New-Object Security.Principal.WindowsPrincipal($wi)
    return $wp.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

function Get-WindsurfPath {
    param([string]$Override)

    if ($Override -and (Test-Path $Override)) {
        return (Resolve-Path $Override).Path
    }

    $candidates = @(
        "$env:ProgramFiles\Windsurf\windsurf.exe",
        "${env:ProgramFiles(x86)}\Windsurf\windsurf.exe",
        "$env:LOCALAPPDATA\Programs\Windsurf\windsurf.exe",
        "$env:LOCALAPPDATA\Windsurf\windsurf.exe"
    )

    foreach ($c in $candidates) {
        if ($c -and (Test-Path $c)) { return (Resolve-Path $c).Path }
    }

    return $null
}

if (-not (Test-IsAdmin)) {
    Write-Host "Ejecuta este script como Administrador."
    exit 1
}

$regBase = 'HKLM:\SOFTWARE\Classes\Directory\shell'
$verbKey = Join-Path $regBase 'OpenWithWindsurf'

if ($Uninstall) {
    if (Test-Path $verbKey) {
        Remove-Item -Path $verbKey -Recurse -Force
        Write-Host "Entrada eliminada correctamente."
    } else {
        Write-Host "No existía entrada para eliminar."
    }
    exit 0
}

$exePath = Get-WindsurfPath -Override $WindsurfPath
if (-not $exePath) {
    Write-Host "No se encontró windsurf.exe. Usa -WindsurfPath para indicar la ruta manualmente."
    exit 2
}

# Crear entrada limpia
New-Item -Path $verbKey -Force | Out-Null
New-ItemProperty -Path $verbKey -Name '(default)' -Value 'Abrir carpeta con Windsurf' -PropertyType String -Force | Out-Null
New-ItemProperty -Path $verbKey -Name 'Icon' -Value "`"$exePath`"" -PropertyType String -Force | Out-Null

# Clave de comando (solo una vez)
$cmdKey = Join-Path $verbKey 'command'
New-Item -Path $cmdKey -Force | Out-Null
New-ItemProperty -Path $cmdKey -Name '(default)' -Value "`"$exePath`" `"%1`"" -PropertyType String -Force | Out-Null

Write-Host "Integración creada correctamente."
Write-Host "Ruta ejecutable: $exePath"
Write-Host "Si no aparece de inmediato, reinicia el Explorador de Windows."
