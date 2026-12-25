#Connect to microsoft graph
Connect-MgGraph -Scopes "User.ReadWrite.All"

#Disable Jane's account

Update-MgUser `
    -UserId "jane.jdoe@YOURDOMAIN.onmicrosoft.com" `
    -AccountEnabled:$false

#Verify

Get-MgUser `
    -UserId "jane.jdoe@YOURDOMAIN.onmicrosoft.com" `
    -Property DisplayName, AccountEnabled |
Select-Object DisplayName, AccountEnabled

#RestoreJanesAccount

Update-MgUser `
    -UserId "jane.jdoe@YOURDOMAIN.onmicrosoft.com" `
    -AccountEnabled:$true
