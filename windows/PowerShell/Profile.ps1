# ── Dotfiles PowerShell profile ──────────────────────────────────
# Windows equivalent of .zshrc — managed by dotfiles repo.

Import-Module posh-git
Import-Module Terminal-Icons

oh-my-posh init pwsh --config "jandedobbeleer" | Invoke-Expression

Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -PredictionViewStyle ListView
Set-PSReadLineOption -EditMode Emacs

# ── User-local executables ───────────────────────────────────────
$userPaths = @((Join-Path $HOME ".cmd"), (Join-Path $HOME ".local\bin"))
$pathEntries = $env:PATH -split [IO.Path]::PathSeparator
$env:PATH = ($userPaths + @($pathEntries | Where-Object { $_ -notin $userPaths })) -join [IO.Path]::PathSeparator

# ── Starship prompt ─────────────────────────────────────────────
if (Get-Command starship -ErrorAction SilentlyContinue) {
    Invoke-Expression (&starship init powershell)
}

# ── Editor ──────────────────────────────────────────────────────
$env:EDITOR = "nvim"

# ── Aliases ─────────────────────────────────────────────────────
Set-Alias -Name lg  -Value lazygit
Set-Alias -Name clipwrite -Value Set-Clipboard
function clipread { Get-Clipboard -Raw }

# ── Zoxide (cd replacement) ─────────────────────────────────────
if (Get-Command zoxide -ErrorAction SilentlyContinue) {
    Invoke-Expression (& { (zoxide init powershell | Out-String) })
}

# ── Fzf integration (PSFzf) ────────────────────────────────────
if (Get-Module -ListAvailable -Name PSFzf) {
    Import-Module PSFzf
    Set-PsFzfOption -PSReadlineChordProvider      'Ctrl+t' `
                    -PSReadlineChordReverseHistory 'Ctrl+r'
}

# ── Dot + fzf integration ──────────────────────────────────────
$dotFzfScript = Join-Path $PSScriptRoot "dot-fzf.ps1"
if (Test-Path $dotFzfScript) {
    . $dotFzfScript
}

# ── Yazi: change working directory on exit (like the zsh `y` function) ──
function y {
    $tmp = [System.IO.Path]::GetTempFileName()
    yazi $args --cwd-file="$tmp"
    $cwd = Get-Content $tmp -ErrorAction SilentlyContinue
    if ($cwd -and $cwd -ne $PWD.Path) {
        Set-Location $cwd
    }
    Remove-Item $tmp -ErrorAction SilentlyContinue
}
