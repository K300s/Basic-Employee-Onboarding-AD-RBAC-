# Basic Employee Onboarding (AD)(RBAC)

Active Directory infrastructure rebuild for a fictional healthcare company, **Northstar Medical Group**, built during the TotalThreat 7-Day Challenge. Covers domain setup, organizational structure, user provisioning, role-based access control and incident resolution.

## Problem Statement

Northstar Medical Group is a fictional, fast-growing healthcare company that handed its identity lifecycle to a third-party MSP. That worked early on, but as the company grew problems started becoming more frequent: users were created manually with no consistent naming and no organization by department, access was handed out one person at a time with no RBAC, and there was no audit trail. Some accounts were over-privileged, others were missing access, and former employees' accounts sometimes stayed active for months, putting Northstar at serious risk in a HIPAA audit.

## Solution Overview

I rebuilt Northstar's identity foundation in Active Directory with a standard employee onboarding process. I set up the NMG.com domain on Windows Server 2022, organized it into department OUs, and set up a security group for each department so access is granted by role, not person by person. I onboarded 15 users with consistent usernames, UPNs, titles and departments, some by hand and some with PowerShell, and checked every change with verification reports. Finally, I worked a mock support ticket (NMG-0047) where a user had been set up with the wrong OU and the wrong access. I investigated it before changing anything, fixed it and documented the resolution.

## Video Walkthrough

🎥 *Coming soon: link will be added after recording.*

## Tools Used

* Windows Server 2022
* Active Directory Domain Services (AD DS)
* DNS
* PowerShell (ActiveDirectory module)
* Oracle VirtualBox
* GitHub

## Project Timeline

* **Day 1:** Domain creation and domain controller promotion
* **Day 2:** Organizational unit and security group design
* **Day 3:** User provisioning and RBAC implementation
* **Day 4:** Incident response and resolution (NMG-0047)
* **Day 5:** Documentation and case study packaging

## Key Accomplishments

* Built the NMG.com domain from scratch and verified domain controller health with dcdiag, including diagnosing expected post-promotion failures (SystemLog, DFSREvent) and configuring an external NTP time source
* Designed department OUs and implemented RBAC with a security group for each
* Provisioned 15 user accounts with consistent SamAccountName, UPN, title and department attributes
* Automated provisioning of 8 accounts with PowerShell (`New-ADUser`, `Add-ADGroupMember`), tested first with `-WhatIf` dry runs
* Diagnosed and resolved a multi-cause access issue (wrong OU + wrong security group) and documented the root cause

## Lessons Learned

* **Rename the server before promoting it.** Renaming after the domain exists risks breaking trust relationships.
* **I'd only written "hello world" before this.** Scripting 8 users from a CSV showed me how much time automation saves and how it keeps everything consistent.
* **Investigate before touching anything.** NMG-0047 had more than one cause, and fixing only the obvious symptom would have left the ticket half broken.

## Repository Structure

| Folder | Contents |
| :--- | :--- |
| `/Documentation` | Domain configuration, OU and security group design, the full user list, and the RBAC structure |
| `/Screenshots` | Proof of each phase, named by day (D1 = Day 1, etc.) |
| `/Incident-Reports` | NMG-0047 resolution report with root cause analysis |
| `/Scripts` | PowerShell scripts for bulk user creation and verification reporting (cleaned-up versions that prompt for the password instead of hardcoding it)

*Day 1–3 screenshots show the environment before incident NMG-0047, so Jane Cooper (jcooper) appears in Operations until her Day 4 move to HR.*
