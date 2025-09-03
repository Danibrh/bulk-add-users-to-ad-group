# Bulk Add Users to Active Directory Group (PowerShell)

This PowerShell script automates the process of adding multiple users from an Excel file into an Active Directory group.

The script was originally created and tested in **PowerShell ISE** and executed in **PowerShell**. The users were successfully added to the requested AD group.

## Features
- Import users directly from Excel.
- Search users in Active Directory by **UserPrincipalName** or **mail**.
- Add valid users to a specified AD group.
- Error handling and logging.

## Requirements
- PowerShell 5.1 or later
- [ImportExcel module](https://github.com/dfinke/ImportExcel)
- ActiveDirectory module
- Administrative permissions in Active Directory

## Usage
1. Update the Excel file path in the script (`$excelFilePath`).
2. Update the AD group name (`$adGroupName`).
3. Prepare your Excel file with a column named **Email**.
4. Run the script in PowerShell with administrative privileges:

```powershell
.\bulk_add_users.ps1
```

## Example Excel File
| Email              |
|--------------------|
| user1@domain.com   |
| user2@domain.com   |
| user3@domain.com   |

## Notes
- This script is designed for **on-premises Active Directory**.
- For **Microsoft Entra ID (Azure AD)**, the script can be adapted using the `Microsoft.Graph` PowerShell module.

---

## Author
Created by **Daniel Bracho**  
GitHub: [@Danibrh](https://github.com/Danibrh)
