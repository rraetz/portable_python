#######################################################
# Author:    Raphael Rätz
# Email:     raphael.raetz@bfh.ch
#
# Purpose:
#   This script activates a *portable Python environment*
#   (created from the embeddable distribution). It updates
#   the PATH and defines a `deactivate` function to restore 
#   the original state.
#
# Usage:
#   In a PowerShell terminal (e.g., in VS Code):
#       .\Scripts\Activate.ps1
#
#   To leave the environment, run:
#       deactivate
#
# Notes:
#   - Changes only affect the current PowerShell session.
#   - Closing the terminal restores the original environment.
#   - Only one environment can be active at a time.
#######################################################

# Portable Python root (one level up from Scripts)
$env:VIRTUAL_ENV = (Split-Path -Parent $PSScriptRoot)

# Save originals
if (-not (Test-Path env:_OLD_VIRTUAL_PATH)) { $env:_OLD_VIRTUAL_PATH = $env:PATH }
if (-not (Test-Path function:\_old_virtual_prompt)) { $function:_old_virtual_prompt = $function:prompt }

# Prepend paths
$env:PATH = "$env:VIRTUAL_ENV;$env:VIRTUAL_ENV\Scripts;$env:PATH"

# Prompt with env name (green) + full path
function global:prompt {
    if (Test-Path env:VIRTUAL_ENV) {
        Write-Host ("(" + (Split-Path -Leaf $env:VIRTUAL_ENV) + ") ") -NoNewline -ForegroundColor Green
    }
    "PS " + (Get-Location) + "> "
}

# Deactivate restores old PATH and prompt
function global:deactivate {
    if (Test-Path env:_OLD_VIRTUAL_PATH) {
        $env:PATH = $env:_OLD_VIRTUAL_PATH
        Remove-Item env:_OLD_VIRTUAL_PATH -ErrorAction SilentlyContinue
    }
    if (Test-Path function:\_old_virtual_prompt) {
        $function:prompt = $function:_old_virtual_prompt
        Remove-Item function:\_old_virtual_prompt -ErrorAction SilentlyContinue
    }
    Remove-Item env:VIRTUAL_ENV -ErrorAction SilentlyContinue
    Remove-Item function:\deactivate -ErrorAction SilentlyContinue
}
