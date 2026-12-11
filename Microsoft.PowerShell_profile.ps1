Import-Module -Name Terminal-Icons

Remove-Item Alias:ls -Force -ErrorAction SilentlyContinue
function ls { eza --icons --group-directories-first @args }

if (Test-Path Alias:cd) { Remove-Item Alias:cd -Force }

function Set-LocationWithPrev {
    if ($args.Count -eq 1 -and $args[0] -eq '-') {
        if ($global:PrevPath) {
            $current = (Get-Location).Path
            Microsoft.PowerShell.Management\Set-Location $global:PrevPath
            $global:PrevPath = $current
        } else {
            Write-Warning "No previous directory recorded"
        }
    } else {
        $global:PrevPath = (Get-Location).Path
        Microsoft.PowerShell.Management\Set-Location @args
    }
}

Set-Alias -Name cd -Value Set-LocationWithPrev -Option AllScope -Force

Set-Alias -Name c -Value Clear-Host
Set-Alias -Name l -Value ls
