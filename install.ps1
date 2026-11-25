$ErrorActionPreference = "Stop"

$BASEDIR = $PSScriptRoot
Set-Location $BASEDIR

if (-not (Get-Command mise -ErrorAction SilentlyContinue)) {
    Write-Error "Error: mise is not installed. See https://mise.jdx.dev/getting-started.html"
}

mise trust (Join-Path $BASEDIR -ChildPath "mise.toml")
mise dotfiles apply --yes $Args
