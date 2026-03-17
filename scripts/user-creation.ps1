$users = @(
    @{FirstName="Bacha"; LastName="Taffess"; OU="Athletes"},
    @{FirstName="Gaddess"; LastName="Bona"; OU="Athletes"},
    @{FirstName="Phil"; LastName="Knight"; OU="Sponsors"},
    @{FirstName="Richard"; LastName="Tom LLC"; OU="Sponsors"},
    @{FirstName="Didymos"; LastName="Likasssa"; OU="IT-admins"},
    @{FirstName="Anna"; LastName="Martins"; OU="Marketing"}
)

foreach ($user in $users) {
    $password = ConvertTo-SecureString "Password123!" -AsPlainText -Force
    New-ADUser `
        -Name "$($user.FirstName) $($user.LastName)" `
        -GivenName $user.FirstName `
        -Surname $user.LastName `
        -Path "OU=$($user.OU),DC=corp,DC=runbridgepro,DC=com" `
        -AccountPassword $password `
        -Enabled $true
}