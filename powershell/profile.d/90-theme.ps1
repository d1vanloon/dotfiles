# Theming

$powerShellRoot = Split-Path -Parent $PSScriptRoot
$ohMyPoshThemePath = Join-Path $powerShellRoot 'theme.omp.json'

oh-my-posh init pwsh --config "$ohMyPoshThemePath" | Invoke-Expression
$defaultWindowTitle = $Host.UI.RawUI.WindowTitle

function Set-PoshGitStatus {
    $global:GitStatus = Get-GitStatus
    $env:POSH_GIT_STRING = Write-GitStatus -Status $global:GitStatus

    if ($global:GitStatus -and $global:GitStatus.RepoName) {
        $windowTitle = $global:GitStatus.RepoName
        $gitDirectory = $global:GitStatus.GitDir

        if (-not [string]::IsNullOrWhiteSpace($gitDirectory)) {
            $worktreesDirectory = Split-Path -Path $gitDirectory -Parent

            if ((Split-Path -Path $worktreesDirectory -Leaf) -ieq 'worktrees') {
                $commonGitDirectory = Split-Path -Path $worktreesDirectory -Parent
                $repositoryRoot = Split-Path -Path $commonGitDirectory -Parent
                $repositoryName = Split-Path -Path $repositoryRoot -Leaf
                $worktreeName = $global:GitStatus.Branch

                if ([string]::IsNullOrWhiteSpace($worktreeName)) {
                    $worktreeName = Split-Path -Path $gitDirectory -Leaf
                }

                $windowTitle = "wt: ${repositoryName}: ${worktreeName}"
            }
        }

        $Host.UI.RawUI.WindowTitle = $windowTitle
    }
    else {
        $Host.UI.RawUI.WindowTitle = $defaultWindowTitle
    }
}

New-Alias -Name 'Set-PoshContext' -Value 'Set-PoshGitStatus' -Scope Global -Force
