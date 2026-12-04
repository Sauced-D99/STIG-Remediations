<#
.SYNOPSIS
    This PowerShell script disables WDigest Authentication so plaintext credentials are not stored in memory.

.NOTES
    Author          : Darius Fields
    LinkedIn        : https://www.linkedin.com/in/darius-f-3a18a8221
    GitHub          : https://github.com/Sauced-D99
    Date Created    : 2026-11-29
    Last Modified   : 2026-11-29
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-CC-000038
    Documentation   : https://stigaview.com/products/win11/v2r11/WN11-CC-000038/

.TESTED ON
    Date(s) Tested  : 2026-12-01
    Tested By       : Darius Fields
    Systems Tested  : Windows 11 (Azure VM)
    PowerShell Ver. : 5.1

.USAGE
    Run in an elevated (Administrator) PowerShell session.
    Example syntax:
    PS C:\> .\WN11-CC-000038.ps1 
#>

# Settings
$RegPath   = "HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\WDigest"
$ValueName = "UseLogonCredential"
$ValueData = 0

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
    Write-Host "[PASS] WN11-CC-000038: $ValueName = $Current" -ForegroundColor Green
} else {
    Write-Host "[FAIL] WN11-CC-000038: $ValueName = $Current (expected $ValueData)" -ForegroundColor Red
}
