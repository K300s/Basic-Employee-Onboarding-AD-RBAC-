<#
.SYNOPSIS
    Shows every department user with their key attributes, then the members of each department group.

.DESCRIPTION
    Quick verification report for the NMG.com lab. Use it after creating or changing users
    to confirm names, usernames, UPNs, titles, departments and group memberships.

.EXAMPLE
    .\Get-UserReport.ps1

.NOTES
    Written with Claude's guidance while learning PowerShell.
    Run, tested, and verified by Kevin Cajero in the NMG.com lab.
    Read-only. This script does not change anything in Active Directory.
#>

Import-Module ActiveDirectory

Write-Host "`n=== Users with a Department set ===" -ForegroundColor Cyan
Get-ADUser -Filter 'Department -like "*"' -Properties Title, Department |
    Sort-Object Department, Name |
    Format-Table Name, SamAccountName, UserPrincipalName, Title, Department, Enabled -AutoSize

$groups = "Finance-Users", "HR-Users", "IT-Users", "Operations-Users"

foreach ($g in $groups) {
    Write-Host "=== $g ===" -ForegroundColor Cyan
    Get-ADGroupMember -Identity $g |
        Sort-Object Name |
        Format-Table Name, SamAccountName -AutoSize
}
