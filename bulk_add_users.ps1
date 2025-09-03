# Import required modules
Import-Module ImportExcel
Import-Module ActiveDirectory

# Path to Excel file containing users
$excelFilePath = "C:\temp\UsersList.xlsx"

# Import users from Excel
$userList = Import-Excel -Path $excelFilePath

# Active Directory group name
$adGroupName = "GROUP_NAME_HERE"

# Loop through users and process each one
foreach ($user in $userList) {
    $email = $user.'Email'
    Write-Host "Searching for user with email: ${email}"

    # Search user in Active Directory by UPN or mail attribute
    $adUser = Get-ADUser -Filter { UserPrincipalName -eq $email -or mail -eq $email } -ErrorAction SilentlyContinue

    if ($adUser) {
        try {
            # Add user to the AD group
            Add-ADGroupMember -Identity $adGroupName -Members $adUser.SamAccountName
            Write-Host "Added ${adUser.SamAccountName} to $adGroupName"
        } catch {
            Write-Host "Failed to add ${adUser.SamAccountName}: $_"
        }
    } else {
        Write-Host "User not found: ${email}"
    }
}
