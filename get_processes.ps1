# PowerShell script to get process list and save to a random file
$randomFileName = "process_list_bZG5vj.txt"
Get-Process | Out-File -FilePath $randomFileName
Write-Host "Process list saved to $randomFileName"