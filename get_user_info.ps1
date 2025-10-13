# PowerShell脚本：获取当前用户信息
# 获取当前登录的用户名
$username = $env:USERNAME
$computername = $env:COMPUTERNAME

# 获取用户的详细信息 (需要在域环境中或有相应权限时才有效)
$userPrincipal = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$userDetails = New-Object PSObject -Property @{
    Username = $userPrincipal.Name
    UserPrincipalName = $userPrincipal.UserPrincipalName
    AuthenticationType = $userPrincipal.AuthenticationType
    IsAuthenticated = $userPrincipal.IsAuthenticated
}

# 输出信息到控制台
Write-Host "当前用户: $username"
Write-Host "计算机名: $computername"
Write-Host "用户详细信息:"
$userDetails | Format-List

# 将信息导出到一个随机命名的文本文件
# 使用当前时间戳作为文件名的一部分以确保唯一性
$timestamp = Get-Date -Format "yyyyMMddHHmmss"
$outputFileName = "UserInfo_$timestamp.txt"
$outputPath = Join-Path $PSScriptRoot $outputFileName

# 准备要写入文件的内容
$outputContent = @"
Current User: $username
Computer Name: $computername
User Details:
Username (from .NET): $($userDetails.Username)
UserPrincipalName: $($userDetails.UserPrincipalName)
AuthenticationType: $($userDetails.AuthenticationType)
IsAuthenticated: $($userDetails.IsAuthenticated)
"@

# 写入文件
$outputContent | Out-File -FilePath $outputPath -Encoding UTF8
Write-Host "用户信息已保存到: $outputPath"
