# Windows 11 STIG Remediations (PowerShell)

PowerShell scripts that fix DISA Windows 11 STIG (v2r11) findings from a Tenable vulnerability scan of a Windows 11 Azure VM.

## Process
1. Scan the VM with Tenable using the DISA Windows 11 STIG audit.
2. Pick a failed check and research the required setting.
3. Write and run a PowerShell script to fix it.
4. Re-scan to confirm the check now passes.

## Remediations

| STIG-ID | Description | Script | Status |
|---|---|---|---|
| WN11-AU-000500 | Application event log size ≥ 32768 KB | [Script](WN11-AU-000500.ps1) | ✅ Fixed |
| WN11-AU-000505 | Security event log size ≥ 1024000 KB | [Script](WN11-AU-000505.ps1) | ⏳ Pending |
| WN11-AU-000510 | System event log size ≥ 32768 KB | [Script](WN11-AU-000510.ps1) | ⏳ Pending |
| WN11-CC-000005 | Disable camera access from the lock screen | [Script](WN11-CC-000005.ps1) | ⏳ Pending |
| WN11-CC-000010 | Disable lock screen slide shows | [Script](WN11-CC-000010.ps1) | ⏳ Pending |
| WN11-CC-000038 | Disable WDigest authentication | [Script](WN11-CC-000038.ps1) | ⏳ Pending |
| WN11-CC-000180 | Turn off Autoplay for non-volume devices | [Script](WN11-CC-000180.ps1) | ⏳ Pending |
| WN11-CC-000315 | Disable "Always install with elevated privileges" | [Script](WN11-CC-000315.ps1) | ⏳ Pending |
| WN11-CC-000330 | WinRM client must not use Basic auth | [Script](WN11-CC-000330.ps1) | ⏳ Pending |
| WN11-CC-000345 | WinRM service must not use Basic auth | [Script](WN11-CC-000345.ps1) | ⏳ Pending |

## Usage
Open PowerShell as Administrator and run:

    Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
    .\WN11-AU-000500.ps1

The script prints a PASS or FAIL message after it checks the new setting.

## Tools
- Tenable Vulnerability Management (DISA Windows 11 STIG audit)
- PowerShell 5.1
- Microsoft Azure (Windows 11 VM)
