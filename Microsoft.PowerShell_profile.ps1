Import-Module -Name Terminal-Icons

oh-my-posh init pwsh --config "catppuccin_mocha" | Invoke-Expression

Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -PredictionViewStyle ListView

New-Alias open ii
set-alias -Name np -value 'C:\Windows\notepad.exe' 
set-alias -Name lz -value 'lazygit'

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

set-alias vs "C:\Program Files\Microsoft Visual Studio\18\Community\Common7\IDE\devenv.exe"

function _copyPath {
    (Get-Location).Path | Set-Clipboard 
  Write-Output "Copied path: $(Get-Clipboard)"
}
set-alias cpa _copyPath

# create function to find an sln or slnx file in the current directory and open it in Visual Studio
function _vs {
  $solution = Get-ChildItem -File | Where-Object { $_.Extension -in '.sln', '.slnx' } | Select-Object -First 1
  if ($solution) {
    Write-Output "Found solution file: $($solution.Name)"
    Start-Process -FilePath $solution.FullName
  }
  else {
    Write-Output "No solution file found in $(Get-Location)"
  }
}
Set-Alias vss _vs
