Import-Module -Name Terminal-Icons
. "C:\Users\chris\Documents\PowerShell\Modules\DotNet\shortcuts.ps1"

oh-my-posh init pwsh --config "$env:POSH_THEMES_PATH\catppuccin_mocha.omp.json" | Invoke-Expression

Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -PredictionViewStyle ListView

New-Alias open ii

set-alias -Name np -value 'C:\Windows\notepad.exe' 

Function _repos {
  Set-Location -Path "$HOME\source\repos"
}
set-alias -name repos -value _repos

Function _sort {
  Get-ChildItem | Sort-Object lastwritetime
}
set-alias -name ll -value _sort

Function _google {
  Start-Process chrome google.com
}
set-alias -name google -value _google

set-alias vs "C:\Program Files\Microsoft Visual Studio\2022\Community\Common7\IDE\devenv.exe"

function _copyPath {
    (Get-Location).Path | Set-Clipboard 
  Write-Output "Copied path: $(Get-Clipboard)"
}
set-alias cpa _copyPath

# create function to that finds a sln file in the current directory and opens it in Visual Studio
function _vs {
  $sln = Get-ChildItem -Filter *.sln
  if ($sln) {
    Write-Output "Found solution file: $($sln.Name)"
    Start-Process -FilePath $sln
  }
  else {
    Write-Output "No solution file found in $(Get-Location)"
  }
}
Set-Alias vss _vs
