# Read-only local Windows identity posture snapshot. No tenant connection is made.
Write-Host "=== COMPUTER ==="
Get-CimInstance Win32_ComputerSystem |
  Select-Object Name, Domain, PartOfDomain, Manufacturer, Model |
  Format-List

Write-Host "=== OS ==="
Get-CimInstance Win32_OperatingSystem |
  Select-Object Caption, Version, BuildNumber, LastBootUpTime |
  Format-List

Write-Host "=== LOCAL ADMINISTRATORS ==="
try {
  Get-LocalGroupMember -Group "Administrators" -ErrorAction Stop |
    Select-Object Name, ObjectClass, PrincipalSource |
    Format-Table -AutoSize
} catch {
  Write-Warning "Unable to enumerate local Administrators group: $($_.Exception.Message)"
}
