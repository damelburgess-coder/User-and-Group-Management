#Create the dynamic security group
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

#membership rule

(user.department -eq "Finance")
and
(user.country -eq "United States")
and
(user.city -eq "Charlotte")

#Verifiy

$Group = Get-MgGroup -Filter "displayName eq 'Finance-Charlotte-Employees'"

Get-MgGroupMember -GroupId $Group.Id -All
