# External commands for lazygit and Neovim. Interactive pwsh uses the profile.
$ErrorActionPreference = 'Stop'
$utf8 = [Text.UTF8Encoding]::new($false)

if ($args[0] -eq 'read') {
    [Console]::OutputEncoding = $utf8
    $text = [string](Get-Clipboard -Raw)
    [Console]::Out.Write($text.Replace("`r`n", "`n"))
    return
}
if ($args[0] -ne 'write') {
    throw 'Use clipread or clipwrite.'
}

# Read the original arguments because pwsh parses strings like -name:value.
$argv = [Environment]::GetCommandLineArgs()
$first = [Array]::IndexOf($argv, '-File') + 3  # skip -File, script path and write
if ($argv.Length -eq $first) {
    [Console]::InputEncoding = $utf8
    $text = [Console]::In.ReadToEnd()
} elseif ($argv.Length -eq $first + 2 -and $argv[$first] -eq '--') {
    $text = $argv[$first + 1]
} elseif ($argv.Length -eq $first + 1 -and $argv[$first] -eq '--backend') {
    'windows'
    return
} else {
    throw 'Usage: clipwrite [--backend | -- TEXT]'
}
Set-Clipboard -Value $text
