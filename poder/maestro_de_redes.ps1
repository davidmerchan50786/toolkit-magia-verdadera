Write-Host "Escaneando red...";
$red = (Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.InterfaceAlias -notlike "*Loopback*" }).IPAddress
$hosts = 1..254 | ForEach-Object { $ip = $red -replace "\d+$", $_; if (Test-Connection $ip -Count 1 -Quiet) { [PSCustomObject]@{ IP = $ip; Nombre = (try { [System.Net.Dns]::GetHostEntry($ip).HostName } catch { $ip }) } } }
$hosts | Format-Table -AutoSize
