<#
.SYNOPSIS
    This PowerShell script ensures that the maximum size of the Windows Application event log is at least 32768 KB (32 MB).

.NOTES
    Author          : Darius Fields
    LinkedIn        : www.linkedin.com/in/darius-f-3a18a8221
    GitHub          : https://github.com/Sauced-D99
    Date Created    : 2026-11-27
    Last Modified   : 2026-11-27
    Version         : 5.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-AU-000500
    Documentation   : https://stigaview.com/products/win11/v2r7/WN11-AU-000500/

.TESTED ON
    Date(s) Tested  : 2026-11-27
    Tested By       : Darius Fields
    Systems Tested  : Windows 11 (Azure VM)
    PowerShell Ver. : 5.1

.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\__remediation_template(STIG-ID-WN10-AU-000500).ps1 
#>

#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
.SYNOPSIS
    Sets the Application event log maximum size policy to 32768 KB (0x8000).

.DESCRIPTION
    Equivalent to importing:
        [HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\EventLog\Application]
        "MaxSize"=dword:00008000
#>

$RegPath   = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\EventLog\Application'
$ValueName = 'MaxSize'
$ValueData = 0x8000   # 32768 KB = 32 MB

try {
    # Create the key (and any missing parent keys) if it doesn't exist
    if (-not (Test-Path -Path $RegPath)) {
        New-Item -Path $RegPath -Force | Out-Null
    }

    # Create or overwrite the DWORD value
    New-ItemProperty -Path $RegPath -Name $ValueName -Value $ValueData `
        -PropertyType DWord -Force -ErrorAction Stop | Out-Null

    # Verify
    $current = (Get-ItemProperty -Path $RegPath -Name $ValueName).$ValueName
    if ($current -eq $ValueData) {
        Write-Host "Success: $RegPath\$ValueName = $current (0x$('{0:X8}' -f $current))" -ForegroundColor Green
    }
    else {
        Write-Warning "Value mismatch: expected $ValueData, found $current"
        exit 1
    }
}
catch {
    Write-Error "Failed to set registry value: $_"
    exit 1
}
