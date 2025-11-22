<#
.SYNOPSIS
	Launch LiveKit dev server, backend agent, and frontend UI on Windows.

.DESCRIPTION
	Mirrors start_app.sh for PowerShell users. Ensures env files exist, installs
	dependencies (if they have not yet been synced), and spawns each service in
	its own PowerShell window so logs remain visible.

.PARAMETER SkipLiveKit
	Omit the local livekit-server process (useful when connecting to LiveKit Cloud).
#>

[CmdletBinding()]
param(
	[switch]$SkipLiveKit
)

$ErrorActionPreference = 'Stop'

function Require-Command {
	param(
		[Parameter(Mandatory = $true)] [string]$Name,
		[Parameter(Mandatory = $true)] [string]$InstallHint
	)

	if (-not (Get-Command $Name -ErrorAction SilentlyContinue)) {
		throw "Command '$Name' not found. Install it first ($InstallHint)."
	}
}

function Ensure-EnvFile {
	param(
		[Parameter(Mandatory = $true)] [string]$Example,
		[Parameter(Mandatory = $true)] [string]$Target
	)

	if (Test-Path $Target) {
		return
	}

	if (-not (Test-Path $Example)) {
		Write-Warning "Missing template '$Example'."
		return
	}

	Copy-Item -Path $Example -Destination $Target
	Write-Host "Created $(Split-Path -Leaf $Target) from template. Update secrets before running." -ForegroundColor Yellow
}

function Run-Step {
	param(
		[Parameter(Mandatory = $true)] [string]$Message,
		[Parameter(Mandatory = $true)] [scriptblock]$Action
	)

	Write-Host "[setup] $Message"
	& $Action
}

function Launch-Window {
	param(
		[Parameter(Mandatory = $true)] [string]$Title,
		[Parameter(Mandatory = $true)] [string]$Command
	)

	Write-Host "Starting $Title ..."
	$proc = Start-Process -FilePath "powershell.exe" -ArgumentList '-NoExit', '-Command', $Command -PassThru
	Write-Host "  PID: $($proc.Id)" -ForegroundColor DarkGray
	return $proc
}

$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location -LiteralPath $repoRoot

Write-Host "Project root: $repoRoot" -ForegroundColor Cyan

Require-Command -Name 'uv' -InstallHint 'https://docs.astral.sh/uv/guide/install'
Require-Command -Name 'pnpm' -InstallHint 'https://pnpm.io/installation'
if (-not $SkipLiveKit) {
	Require-Command -Name 'livekit-server' -InstallHint 'https://docs.livekit.io/home/self-hosting/local/'
}

$backendDir = Join-Path $repoRoot 'backend'
$frontendDir = Join-Path $repoRoot 'frontend'

Ensure-EnvFile -Example (Join-Path $backendDir '.env.example') -Target (Join-Path $backendDir '.env.local')
Ensure-EnvFile -Example (Join-Path $frontendDir '.env.example') -Target (Join-Path $frontendDir '.env.local')

if (-not (Test-Path (Join-Path $backendDir '.venv'))) {
	Run-Step -Message 'Installing backend dependencies (uv sync)' -Action {
		Push-Location $backendDir
		uv sync
		Pop-Location
	}
}

if (-not (Test-Path (Join-Path $frontendDir 'node_modules'))) {
	Run-Step -Message 'Installing frontend dependencies (pnpm install)' -Action {
		Push-Location $frontendDir
		pnpm install
		Pop-Location
	}
}

$processes = @()

if (-not $SkipLiveKit) {
	$processes += Launch-Window -Title 'LiveKit Server' -Command "Set-Location -LiteralPath `"$repoRoot`"; livekit-server --dev"
}

$processes += Launch-Window -Title 'Backend Agent' -Command "Set-Location -LiteralPath `"$backendDir`"; uv run python src/agent.py dev"
$processes += Launch-Window -Title 'Frontend UI' -Command "Set-Location -LiteralPath `"$frontendDir`"; pnpm dev"

Write-Host "All services launched. Close the spawned windows to stop them." -ForegroundColor Green
Write-Host "If you used temporary keys, remember to revoke them once finished." -ForegroundColor Yellow