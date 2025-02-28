function _db {
    dotnet build 
}
function _dr {
    dotnet run
}
function _dw {
    dotnet watch
}
Set-Alias -Name "db" -Value _db
Set-Alias -Name "dr" -Value _dr
Set-Alias -Name "dw" -Value _dw
