$ErrorActionPreference = "Stop"
$Repo = "benerep/homebrew-tap"
$Arch = if ([System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture -eq [System.Runtime.InteropServices.Architecture]::Arm64) { "arm64" } else { "x64" }
$Release = Invoke-RestMethod -Uri "https://api.github.com/repos/$Repo/releases/latest"
$Tag = $Release.tag_name
$Version = $Tag.TrimStart("v")
$Installer = Join-Path $env:TEMP "BeneRep-$Version-win-$Arch.exe"
$Url = "https://github.com/$Repo/releases/download/$Tag/BeneRep-$Version-win-$Arch.exe"
Write-Host "Downloading $Url..."
Invoke-WebRequest -Uri $Url -OutFile $Installer
Start-Process -Wait -FilePath $Installer
Remove-Item -Force $Installer -ErrorAction SilentlyContinue
