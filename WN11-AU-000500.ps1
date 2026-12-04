<#
.SYNOPSIS
    This PowerShell script ensures that the maximum size of the Windows Application event log is at least 32768 KB (32 MB).

.NOTES
    Author          : Darius Fields
    LinkedIn        : https://www.linkedin.com/in/darius-f-3a18a8221
    GitHub          : https://github.com/Sauced-D99
    Date Created    : 2026-11-27
    Last Modified   : 2026-12-04
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-AU-000500
    Documentation   : https://stigaview.com/products/win11/v2r11/WN11-AU-000500/

.TESTED ON
    Date(s) Tested  : 2026-11-27
    Tested By       : Darius Fields
    Systems Tested  : Windows 11 (Azure VM)
    PowerShell Ver. : 5.1

.USAGE
    Run in an elevated (Administrator) PowerShell session.
    Example syntax:
    PS C:\> .\WN11-AU-000500.ps1
#>

#Requires -Version 5.1
#Requires -RunAsAdministrator

# Settings
$RegPath   = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\EventLog\Application"
$ValueName = "MaxSize"
$ValueData = 32768   # KB (32 MB)

try {
    # Create the registry key if it doesn't exist
    if (-not (Test-Path -Path $RegPath)) {
        New-Item -Path $RegPath -Force | Out-Null
    }

    # Apply the setting
    New-ItemProperty -Path $RegPath -Name $ValueName -Value $ValueData `
        -PropertyType DWord -Force -ErrorAction Stop | Out-Null

    # Verify
    $Current = (Get-ItemProperty -Path $RegPath -Name $ValueName).$ValueName
    if ($Current -eq $ValueData) {
        Write-Host "[PASS] WN11-AU-000500: $ValueName = $Current" -ForegroundColor Green
    }
    else {
        Write-Host "[FAIL] WN11-AU-000500: $ValueName = $Current (expected $ValueData)" -ForegroundColor Red
        exit 1
    }
}
catch {
    Write-Error "Failed to set registry value: $_"
    exit 1
}
