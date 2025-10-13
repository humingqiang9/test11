# PowerShell Script to get current user information
Write-Host "Getting current user information..."
$currentUser = $env:USERNAME
$currentUserDetails = Get-LocalUser -Name $currentUser
Write-Output "Username: $currentUser"
Write-Output "Full Name: $($currentUserDetails.FullName)"
Write-Output "Description: $($currentUserDetails.Description)"
Write-Output "Enabled: $($currentUserDetails.Enabled)"
Write-Output "Last Logon: $($currentUserDetails.LastLogon)"