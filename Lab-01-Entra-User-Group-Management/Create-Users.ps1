$PasswordProfile = @{
    Password = Read-Host "Enter temporary password"
    ForceChangePasswordNextSignIn = $true
}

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
