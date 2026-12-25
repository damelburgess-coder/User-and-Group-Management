# User-and-Group-Management

Microsoft Entra ID – User and Group Management

**Difficulty:** Beginner / Intermediate  
**Technology:** Microsoft Entra ID, Microsoft Graph PowerShell  
**Category:** Identity and Access Management (IAM)

## 1. Lab Objective

The purpose of this lab is to practice managing users, security groups, directory roles, and account access using Microsoft Entra ID and PowerShell.

This lab simulates an organization onboarding employees into its Finance department while implementing identity management and access control.

### Scenario

We are creating three test employees who work in the Finance department in Charlotte, North Carolina, United States.

| Employee | Job Title | Department | Location |
|---|---|---|---|
| John JDoe | SOC Analyst | Finance | Charlotte, NC |
| Jane JDoe | Helpdesk Tech | Finance | Charlotte, NC |
| Mike JDoe | Identity Admin | Finance | Charlotte, NC |

## 2. Prerequisites

- An active Microsoft Entra ID tenant.
- Access to the Microsoft Entra admin center.
- Microsoft Graph PowerShell SDK installed.
- Appropriate administrative permissions.
- A test environment (avoid experimenting with production accounts).

Install Microsoft Graph PowerShell:

```powershell
Install-Module Microsoft.Graph -Scope CurrentUser
```

Connect to Microsoft Graph:

```powershell
Connect-MgGraph -Scopes "User.ReadWrite.All", "Group.ReadWrite.All", "RoleManagement.ReadWrite.Directory"
```

Verify your connection:

```powershell
Get-MgContext
```

## 3. Create Three Test Users

We will create three employees with different job titles but matching department and location attributes.

### Step 1: Set a temporary password

```powershell
$PasswordProfile = @{
    Password = Read-Host "Enter temporary password"
    ForceChangePasswordNextSignIn = $true
}
```

### Step 2: Create John

```powershell
New-MgUser `
    -DisplayName "John JDoe" `
    -GivenName "John" `
    -Surname "JDoe" `
    -UserPrincipalName "john.jdoe@YOURDOMAIN.onmicrosoft.com" `
    -MailNickname "john.jdoe" `
    -Department "Finance" `
    -JobTitle "SOC Analyst" `
    -City "Charlotte" `
    -State "North Carolina" `
    -Country "United States" `
    -UsageLocation "US" `
    -PasswordProfile $PasswordProfile `
    -AccountEnabled:$true
```

### Step 3: Create Jane

```powershell
New-MgUser `
    -DisplayName "Jane JDoe" `
    -GivenName "Jane" `
    -Surname "JDoe" `
    -UserPrincipalName "jane.jdoe@YOURDOMAIN.onmicrosoft.com" `
    -MailNickname "jane.jdoe" `
    -Department "Finance" `
    -JobTitle "Helpdesk Tech" `
    -City "Charlotte" `
    -State "North Carolina" `
    -Country "United States" `
    -UsageLocation "US" `
    -PasswordProfile $PasswordProfile `
    -AccountEnabled:$true
```

### Step 4: Create Mike

```powershell
New-MgUser `
    -DisplayName "Mike JDoe" `
    -GivenName "Mike" `
    -Surname "JDoe" `
    -UserPrincipalName "mike.jdoe@YOURDOMAIN.onmicrosoft.com" `
    -MailNickname "mike.jdoe" `
    -Department "Finance" `
    -JobTitle "Identity Admin" `
    -City "Charlotte" `
    -State "North Carolina" `
    -Country "United States" `
    -UsageLocation "US" `
    -PasswordProfile $PasswordProfile `
    -AccountEnabled:$true
```

**Note:** Replace `YOURDOMAIN` with your tenant's verified domain. For a real environment, use unique temporary passwords and follow your organization's credential-handling policies.

### Step 5: Verify user creation

```powershell
Get-MgUser -All |
Select-Object DisplayName, UserPrincipalName, Department, JobTitle, City, Country
```

**Expected result:** Three users should appear with the Finance department and Charlotte location attributes.

## 4. Create a Dynamic Security Group

Instead of manually adding users to a group, we will configure a dynamic membership rule.

This allows Microsoft Entra ID to automatically evaluate user attributes and determine group membership.

### Step 1: Create the dynamic security group

```powershell
$MembershipRule = '(user.department -eq "Finance") and (user.country -eq "United States") and (user.city -eq "Charlotte")'

New-MgGroup `
    -DisplayName "Finance-Charlotte-Employees" `
    -Description "Dynamic group for Finance employees located in Charlotte NC" `
    -MailEnabled:$false `
    -MailNickname "FinanceCharlotteEmployees" `
    -SecurityEnabled:$true `
    -GroupTypes @("DynamicMembership") `
    -MembershipRule $MembershipRule `
    -MembershipRuleProcessingState "On"
```

### Step 2: Understand the membership rule

```text
(user.department -eq "Finance")
and
(user.country -eq "United States")
and
(user.city -eq "Charlotte")
```

The rule checks three user attributes:

- Department must equal Finance.
- Country must equal United States.
- City must equal Charlotte.

Any user matching all three conditions should become a member of the group.

### Step 3: Verify group membership

```powershell
$Group = Get-MgGroup -Filter "displayName eq 'Finance-Charlotte-Employees'"

Get-MgGroupMember -GroupId $Group.Id -All
```

**Expected result:** John, Jane, and Mike should appear as group members after dynamic membership processing completes.

**Important:** Dynamic group membership is automatically managed. You cannot manually add or remove individual members from a dynamic group. To change membership, update the user's attributes or the membership rule.

## 5. Assign Microsoft Entra Directory Roles

Directory roles provide administrative permissions within Microsoft Entra ID.

For this exercise, we will assign different roles to our test employees.

| Employee | Assigned Directory Role |
|---|---|
| John | User Administrator |
| Jane | Helpdesk Administrator |
| Mike | Reports Reader |

### Step 1: Retrieve the users and role definitions

```powershell
$John = Get-MgUser -UserId "john.jdoe@YOURDOMAIN.onmicrosoft.com"
$Jane = Get-MgUser -UserId "jane.jdoe@YOURDOMAIN.onmicrosoft.com"
$Mike = Get-MgUser -UserId "mike.jdoe@YOURDOMAIN.onmicrosoft.com"

$UserAdminRole = Get-MgRoleManagementDirectoryRoleDefinition -Filter "displayName eq 'User Administrator'"

$HelpdeskRole = Get-MgRoleManagementDirectoryRoleDefinition -Filter "displayName eq 'Helpdesk Administrator'"

$ReportsRole = Get-MgRoleManagementDirectoryRoleDefinition -Filter "displayName eq 'Reports Reader'"
```

### Step 2: Assign the roles

```powershell
New-MgRoleManagementDirectoryRoleAssignment `
    -PrincipalId $John.Id `
    -RoleDefinitionId $UserAdminRole.Id `
    -DirectoryScopeId "/"

New-MgRoleManagementDirectoryRoleAssignment `
    -PrincipalId $Jane.Id `
    -RoleDefinitionId $HelpdeskRole.Id `
    -DirectoryScopeId "/"

New-MgRoleManagementDirectoryRoleAssignment `
    -PrincipalId $Mike.Id `
    -RoleDefinitionId $ReportsRole.Id `
    -DirectoryScopeId "/"
```

### Step 3: Verify role assignments

```powershell
Get-MgRoleManagementDirectoryRoleAssignment -All
```

**Expected result:** Each employee should have the assigned directory role.

**Security consideration:** Directory roles provide different levels of administrative access. Always follow the principle of least privilege and assign only the permissions required for someone's responsibilities. In a production environment, consider Privileged Identity Management (PIM) and eligible, time-limited role assignments.

## 6. Disable and Restore a User Account

Account disabling is an important part of identity lifecycle management.

For example, when an employee leaves an organization or an account needs to be temporarily restricted, administrators may need to disable access.

### Step 1: Connect to Microsoft Graph

```powershell
Connect-MgGraph -Scopes "User.ReadWrite.All"
```

### Step 2: Disable Jane's account

```powershell
Update-MgUser `
    -UserId "jane.jdoe@YOURDOMAIN.onmicrosoft.com" `
    -AccountEnabled:$false
```

### Step 3: Verify the account status

```powershell
Get-MgUser `
    -UserId "jane.jdoe@YOURDOMAIN.onmicrosoft.com" `
    -Property DisplayName, AccountEnabled |
Select-Object DisplayName, AccountEnabled
```

**Expected result:**

```text
DisplayName    AccountEnabled
-----------    --------------
Jane JDoe      False
```

### Step 4: Restore Jane's account

```powershell
Update-MgUser `
    -UserId "jane.jdoe@YOURDOMAIN.onmicrosoft.com" `
    -AccountEnabled:$true
```

Verify that the account is enabled again using the previous verification command.

## 7. Troubleshooting and Validation

During this lab, the following items should be checked:

| Issue | What to investigate |
|---|---|
| User creation fails | Check tenant domain, permissions, and UPN uniqueness. |
| Dynamic group is empty | Verify department, country, and city attributes. |
| User isn't appearing in group | Check dynamic membership processing status. |
| Directory role assignment fails | Verify administrative permissions and role definitions. |
| Account won't disable | Check Graph connection scopes and permissions. |

## 8. Skills Demonstrated

By completing this lab, I practiced:

- Microsoft Entra ID user provisioning.
- User attributes and directory properties.
- Security group creation.
- Dynamic group membership rules.
- Microsoft Entra directory role assignments.
- Role-based access control (RBAC).
- PowerShell automation using Microsoft Graph.
- Account disabling and restoration.
- Identity lifecycle management.
- Basic IAM troubleshooting and validation.

## 9. Screenshots / Evidence

Add screenshots to the GitHub repository demonstrating:

1. Three successfully created users in Microsoft Entra ID.
2. User properties showing Finance and Charlotte attributes.
3. Dynamic security group configuration and membership rule.
4. Three users appearing in the dynamic group.
5. Assigned directory roles.
6. Jane's account disabled.
7. Jane's account successfully restored.

---

**Lab Status:** Completed / In Progress

**Key Takeaway:** This lab demonstrates how administrators can automate user provisioning, manage group membership, assign directory roles, and control account access using Microsoft Entra ID and Microsoft Graph PowerShell.
