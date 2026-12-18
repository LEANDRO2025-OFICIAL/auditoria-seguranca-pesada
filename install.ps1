<#
 Instalador da skill auditoria-seguranca-pesada para Claude Code (Windows) / Installer for the auditoria-seguranca-pesada skill.
 Só copia arquivos locais deste repositório. Sem rede, sem administrador, sem telemetria.
 Copies local files from this repository only. No network, no admin rights, no telemetry.

 Uso / Usage:
   powershell -ExecutionPolicy Bypass -File .\install.ps1
   powershell -ExecutionPolicy Bypass -File .\install.ps1 -Uninstall
   powershell -ExecutionPolicy Bypass -File .\install.ps1 -DryRun
   powershell -ExecutionPolicy Bypass -File .\install.ps1 -Dir C:\caminho\skills
#>
[CmdletBinding()]
param(
  [switch]$Uninstall,
  [switch]$DryRun,
  [string]$Dir
)
$ErrorActionPreference = 'Stop'

$Skill  = 'auditoria-seguranca-pesada'
$Marker = '.installed-by-repo'
$Here   = Split-Path -Parent $MyInvocation.MyCommand.Path
$Src    = Join-Path (Join-Path $Here 'skills') $Skill

if ($Dir) { $DestRoot = $Dir }
elseif ($env:CLAUDE_SKILLS_DIR) { $DestRoot = $env:CLAUDE_SKILLS_DIR }
elseif ($env:CLAUDE_HOME) { $DestRoot = Join-Path $env:CLAUDE_HOME 'skills' }
else { $DestRoot = Join-Path (Join-Path $HOME '.claude') 'skills' }
$Dest = Join-Path $DestRoot $Skill

function Invoke-Step([string]$Text, [scriptblock]$Action) {
  if ($DryRun) { Write-Host "[dry-run] $Text" } else { & $Action }
}

if ($Uninstall) {
  if (-not (Test-Path -LiteralPath $Dest)) { Write-Host "Nada a remover / nothing to remove: $Dest"; exit 0 }
  if (-not (Test-Path -LiteralPath (Join-Path $Dest $Marker))) {
    Write-Error "Recusado / refused: $Dest não foi instalado por este script (sem marcador) / not installed by this script."
    exit 1
  }
  Invoke-Step "remove $Dest" { Remove-Item -LiteralPath $Dest -Recurse -Force }
  Write-Host "Removida / removed: $Dest"
  exit 0
}

if (-not (Test-Path -LiteralPath (Join-Path $Src 'SKILL.md'))) {
  Write-Error "SKILL.md não encontrado / not found em $Src. Rode a partir do repositório clonado."
  exit 1
}

if ((Test-Path -LiteralPath $Dest) -and -not (Test-Path -LiteralPath (Join-Path $Dest $Marker))) {
  $Backup = "$Dest.bak-" + (Get-Date -Format 'yyyyMMddHHmmss')
  Write-Host "Cópia existente não instalada por este script, backup em / existing copy backed up to: $Backup"
  Invoke-Step "move $Dest -> $Backup" { Move-Item -LiteralPath $Dest -Destination $Backup }
}

if ($DryRun) { Write-Host "[dry-run] copiaria / would copy $Src -> $Dest"; exit 0 }

New-Item -ItemType Directory -Force -Path $DestRoot | Out-Null
$Tmp = Join-Path $DestRoot ('.' + $Skill + '.tmp.' + [guid]::NewGuid().ToString('N'))
try {
  New-Item -ItemType Directory -Path $Tmp | Out-Null
  Copy-Item -Path (Join-Path $Src '*') -Destination $Tmp -Recurse -Force
  Set-Content -LiteralPath (Join-Path $Tmp $Marker) -Value 'installed-by-script'
  if (Test-Path -LiteralPath $Dest) { Remove-Item -LiteralPath $Dest -Recurse -Force }
  Move-Item -LiteralPath $Tmp -Destination $Dest
} finally {
  if (Test-Path -LiteralPath $Tmp) { Remove-Item -LiteralPath $Tmp -Recurse -Force }
}

Write-Host "OK: skill '$Skill' instalada em / installed at $Dest"
Write-Host "Reinicie o Claude Code ou abra uma nova sessão. / Restart Claude Code or open a new session."
Write-Host "Desinstalar / uninstall: .\install.ps1 -Uninstall"
