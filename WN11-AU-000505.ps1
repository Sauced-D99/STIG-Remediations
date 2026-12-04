<#
.SYNOPSIS
    This PowerShell script ensures that the maximum size of the Windows Security event log is at least 5120000 KB (~5 GB).

.NOTES
    Author          : Darius Fields
    LinkedIn        : https://www.linkedin.com/in/darius-f-3a18a8221
    GitHub          : https://github.com/Sauced-D99
    Date Created    : 2026-11-29
    Last Modified   : 2026-11-29
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-AU-000505
    Documentation   : https://stigaview.com/products/win11/v2r11/WN11-AU-000505/

.TESTED ON
    Date(s) Tested  : 2026-11-29
    Tested By       : Darius Fields
    Systems Tested  : Windows 11 (Azure VM)
    PowerShell Ver. : 5.1

.USAGE
    Run in an elevated (Administrator) PowerShell session.
    Example syntax:
    PS C:\> .\WN11-AU-000505.ps1 
#>

# Settings
$RegPath   = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\EventLog\Security"
$ValueName = "MaxSize"
$ValueData = 5120000

# Require Administrator
$IsAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $IsAdmin) { Write-Error "Run this script as Administrator."; exit 1 }

# Create the registry key if it doesn't exist
if (-not (Test-Path $RegPath)) {
    New-Item -Path $RegPath -Force | Out-Null
}

# Apply the setting
New-ItemProperty -Path $RegPath -Name $ValueName -Value $ValueData -PropertyType DWord -Force | Out-Null

# Verify
$Current = (Get-ItemProperty -Path $RegPath -Name $ValueName).$ValueName
if ($Current -eq $ValueData) {
    Write-Host "[PASS] WN11-AU-000505: $ValueName = $Current" -ForegroundColor Green
} else {
    Write-Host "[FAIL] WN11-AU-000505: $ValueName = $Current (expected $ValueData)" -ForegroundColor Red
}
