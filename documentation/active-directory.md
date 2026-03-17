# Active Directory Structure

To organize the RunBridgePro infrastructure, Organizational Units (OUs) were created to separate users, athletes, and IT resources.

## Organizational Units

The following OU structure was implemented:

- Staff
- IT-Admins
- Athletes
- Workstations
- Marketing

![OU Structure](/images/Ad-OU-structure.png)

---

## PowerShell Automation

To automate the creation of Organizational Units and users, a PowerShell script was used.

Script:

`create_ous_users.ps1`

Location:

`scripts/create_ous_users.ps1`

[View Script](../scripts/user-creation.ps1)

---
