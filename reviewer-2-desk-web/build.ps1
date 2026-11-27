# Builds index.html for GitHub Pages from ..\reviewer-2-desk.html (the version published in Claude).
#   powershell -ExecutionPolicy Bypass -File reviewer-2-desk-web\build.ps1
# Edit the app in ..\reviewer-2-desk.html, run this, then bump VERSION in sw.js and upload.
$ErrorActionPreference = 'Stop'
$HERE = Split-Path -Parent $MyInvocation.MyCommand.Path
$src = [IO.File]::ReadAllText((Join-Path $HERE '..\reviewer-2-desk.html'), [Text.Encoding]::UTF8)
$cut = $src.IndexOf('<header class="top">')
if ($cut -lt 0) { throw 'Could not find <header class="top"> in reviewer-2-desk.html' }
$headPart = $src.Substring(0, $cut).Trim()
$bodyPart = $src.Substring($cut).Trim()
$head = @'
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">
<meta name="description" content="Read the decision twice, sort every reviewer comment, and build a calm response letter. Your text stays on your device.">
<meta name="theme-color" content="#ffffff" media="(prefers-color-scheme: light)">
<meta name="theme-color" content="#151c26" media="(prefers-color-scheme: dark)">
<link rel="manifest" href="manifest.webmanifest">
<link rel="icon" href="icons/favicon-32.png" type="image/png" sizes="32x32">
<link rel="apple-touch-icon" href="icons/apple-touch-icon.png">
<meta name="mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-status-bar-style" content="default">
<meta name="apple-mobile-web-app-title" content="R2 Desk">
<style>:root{color-scheme:light;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}body{margin:0;font:14px system-ui,sans-serif}img{max-width:100%}[hidden]{display:none!important}</style>
'@
$html = $head + "`n" + $headPart + "`n</head>`n<body>`n" + $bodyPart + "`n</body>`n</html>`n"
[IO.File]::WriteAllText((Join-Path $HERE 'index.html'), $html, [Text.UTF8Encoding]::new($false))
Write-Host "built: $(Join-Path $HERE 'index.html')"
