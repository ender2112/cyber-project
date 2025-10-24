.NOTES
    Author          : Jacob Anderson
    LinkedIn        : linkedin.com/in/jacob-anderson-4050a5189
    GitHub          : github.com/ender2112
    Date Created    : 2025-10-24
    Last Modified   : 2024-10-24
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-AU-000500



.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\__remediation_template(STIG-ID-WN10-AU-000500).ps1 
#>


# WN11-AU-000500.ps1
# Description: Implements the STIG setting for Application Event Log max size.

# Registry path and value details
$RegPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\EventLog\Application"
$ValueName = "MaxSize"
$DesiredValue = 32768  # in KB (32 MB)

# Ensure the key exists
if (-not (Test-Path $RegPath)) {
    New-Item -Path $RegPath -Force | Out-Null
    Write-Host "Created registry key: $RegPath"
}

# Get current value if it exists
$currentValue = (Get-ItemProperty -Path $RegPath -Name $ValueName -ErrorAction SilentlyContinue).$ValueName

# Apply only if missing or smaller than desired
if ($null -eq $currentValue -or $currentValue -lt $DesiredValue) {
    Set-ItemProperty -Path $RegPath -Name $ValueName -Value $DesiredValue -Type DWord
    Write-Host "Set $ValueName to $DesiredValue KB at $RegPath"
} else {
    Write-Host "Current value ($currentValue KB) already meets or exceeds requirement."
}
