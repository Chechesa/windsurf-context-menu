# Add-Antigravity-Context.ps1
# Agrega una entrada separada para la version/update "Antigravity" sin tocar el script original.
# Ejecutar como Administrador. Usa -Uninstall para quitarla.

param(
    [switch]$Uninstall,
    [string]$AppPath
)

function Test-IsAdmin {
    $wi = [Security.Principal.WindowsIdentity]::GetCurrent()
    $wp = New-Object Security.Principal.WindowsPrincipal($wi)
    return $wp.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

function Resolve-EditorPath {
    param([string]$Override)

    if ($Override -and (Test-Path $Override)) {
        return (Resolve-Path $Override).Path
    }

    $candidates = @(
        "$env:ProgramFiles\Windsurf\antigravity.exe",
        "$env:ProgramFiles\Antigravity\antigravity.exe",
        "${env:ProgramFiles(x86)}\Windsurf\antigravity.exe",
        "${env:ProgramFiles(x86)}\Antigravity\antigravity.exe",
        "$env:LOCALAPPDATA\Programs\Windsurf\antigravity.exe",
        "$env:LOCALAPPDATA\Programs\Antigravity\antigravity.exe",
        "$env:LOCALAPPDATA\Windsurf\antigravity.exe",
        "$env:LOCALAPPDATA\Antigravity\antigravity.exe"
    )

    foreach ($c in $candidates) {
        if ($c -and (Test-Path $c)) { return (Resolve-Path $c).Path }
    }

    foreach ($cmdName in @("antigravity")) {
        $cmd = Get-Command $cmdName -ErrorAction SilentlyContinue
        if ($cmd -and $cmd.Source -and (Test-Path $cmd.Source)) {
            return (Resolve-Path $cmd.Source).Path
        }
    }

    return $null
}

if (-not (Test-IsAdmin)) {
    Write-Host "Ejecuta este script como Administrador."
    exit 1
}

$regBase = "HKLM:\SOFTWARE\Classes\Directory\shell"
$verbKey = Join-Path $regBase "OpenWithAntigravity"

if ($Uninstall) {
    if (Test-Path $verbKey) {
        Remove-Item -Path $verbKey -Recurse -Force
        Write-Host "Entrada Antigravity eliminada correctamente."
    } else {
        Write-Host "No existia entrada Antigravity para eliminar."
    }
    exit 0
}

$exePath = Resolve-EditorPath -Override $AppPath
if (-not $exePath) {
    Write-Host "No se encontro antigravity.exe. Usa -AppPath para indicar la ruta manualmente."
    exit 2
}

New-Item -Path $verbKey -Force | Out-Null
New-ItemProperty -Path $verbKey -Name "(default)" -Value "Abrir carpeta con Antigravity" -PropertyType String -Force | Out-Null
New-ItemProperty -Path $verbKey -Name "Icon" -Value "`"$exePath`"" -PropertyType String -Force | Out-Null

$cmdKey = Join-Path $verbKey "command"
New-Item -Path $cmdKey -Force | Out-Null
New-ItemProperty -Path $cmdKey -Name "(default)" -Value "`"$exePath`" `"%1`"" -PropertyType String -Force | Out-Null

Write-Host "Integracion Antigravity creada correctamente."
Write-Host "Ruta ejecutable: $exePath"
Write-Host "Si no aparece de inmediato, reinicia el Explorador de Windows."
