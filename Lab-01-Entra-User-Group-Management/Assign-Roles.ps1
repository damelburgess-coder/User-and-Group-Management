#Retrieve the users and role definitions
$John = Get-MgUser -UserId "john.jdoe@YOURDOMAIN.onmicrosoft.com"
$Jane = Get-MgUser -UserId "jane.jdoe@YOURDOMAIN.onmicrosoft.com"
$Mike = Get-MgUser -UserId "mike.jdoe@YOURDOMAIN.onmicrosoft.com"

#Assign the roles

$UserAdminRole = Get-MgRoleManagementDirectoryRoleDefinition -Filter "displayName eq 'User Administrator'"

$HelpdeskRole = Get-MgRoleManagementDirectoryRoleDefinition -Filter "displayName eq 'Helpdesk Administrator'"

$ReportsRole = Get-MgRoleManagementDirectoryRoleDefinition -Filter "displayName eq 'Reports Reader'"

#Verify role assignments

Get-MgRoleManagementDirectoryRoleAssignment -All
