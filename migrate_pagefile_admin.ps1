$ErrorActionPreference = 'Stop'
$mm = 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management'
$oldPaging = (Get-ItemProperty $mm -Name PagingFiles).PagingFiles
Write-Output ("Backup | PagingFiles=[" + $oldPaging + "]")
Set-ItemProperty $mm -Name AutomaticManagedPagefile -Value 0 -Type DWord -Force
Set-ItemProperty $mm -Name PagingFiles -Value @('D:\pagefile.sys 0 0') -Type MultiString -Force
$now = (Get-ItemProperty $mm -Name PagingFiles).PagingFiles
Write-Output ("Verify | PagingFiles=[" + $now + "]")
Write-Output "DONE: pagefile moved to D:\pagefile.sys (system managed). Reboot to apply."