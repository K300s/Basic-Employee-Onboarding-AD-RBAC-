<#
.SYNOPSIS
    Creates Active Directory users in bulk from a CSV file and adds each one to a security group.

.DESCRIPTION
    Reads one user per row from a CSV (FirstName, LastName, Username, Title, Department, OU, Group),
    creates the account with a consistent naming convention (UPN = username@NMG.com),
    and adds the user to their department security group.

    Built for the NMG.com lab (TotalThreat 7-Day Challenge, Day 3).

.PARAMETER CsvPath
    Path to the CSV file. Defaults to C:\Scripts\nmg-users.csv

.EXAMPLE
    .\New-BulkUsers.ps1 -WhatIf
    Dry run. Shows what would be created without changing anything.

.EXAMPLE
    .\New-BulkUsers.ps1
    Creates the users for real. Prompts for the default password.

.NOTES
    Written with Claude's guidance while learning PowerShell.
    Run, tested, and verified by Kevin Cajero in the NMG.com lab.
    The password is asked for at run time and is never stored in this file.
#>

[CmdletBinding(SupportsShouldProcess)]
param(
    [string]$CsvPath = "C:\Scripts\nmg-users.csv"
)

Import-Module ActiveDirectory

# Ask for the default password instead of hardcoding it in the script
$password = Read-Host "Enter default password for new users" -AsSecureString

# Read the CSV. Each row becomes one user object ($u)
$users = Import-Csv $CsvPath

foreach ($u in $users) {

    # Every attribute for the new account, in one place
    $params = @{
        Name                  = "$($u.FirstName) $($u.LastName)"
        GivenName             = $u.FirstName
        Surname               = $u.LastName
        DisplayName           = "$($u.FirstName) $($u.LastName)"
        SamAccountName        = $u.Username
        UserPrincipalName     = "$($u.Username)@NMG.com"
        Title                 = $u.Title
        Department            = $u.Department
        Path                  = $u.OU
        AccountPassword       = $password
        Enabled               = $true
        ChangePasswordAtLogon = $false   # lab only: real users should change it at first logon
        PasswordNeverExpires  = $true    # lab only
    }

    # Dry run: show what would happen, skip the group add (the user doesn't exist yet)
    if ($WhatIfPreference) {
        New-ADUser @params
        Write-Host "Would add $($u.Username) to $($u.Group)" -ForegroundColor Yellow
        continue
    }

    try {
        New-ADUser @params -ErrorAction Stop
        Add-ADGroupMember -Identity $u.Group -Members $u.Username -ErrorAction Stop
        Write-Host "Created $($u.Username) in $($u.Department) and added to $($u.Group)" -ForegroundColor Green
    }
    catch {
        Write-Host "FAILED on $($u.Username): $($_.Exception.Message)" -ForegroundColor Red
    }
}
