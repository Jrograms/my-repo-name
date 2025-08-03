# oh my posh setup and theme
# --------------------------------------------------
oh-my-posh init pwsh --config "$env:POSH_THEMES_PATH/negligible.omp.json" | Invoke-Expression


# Dir Navigation
# --------------------------------------------------
function ~ { cd "$env:USERPROFILE" }

function \ { cd "\" }

function .. { cd ".." }

function nvimconf {
  nvim "$env:USERPROFILE\AppData\local\nvim\"
}

# --------------------------------------------------

# Quick Edit Files
#---------------------------------------------------
function hosts { nvim "C:\Windows\System32\drivers\etc\hosts" }

function profile {
  nvim $PROFILE
}

# Git Shorteners
# --------------------------------------------------

function gstatus { gh auth status }

function gswitch { gh auth switch }

# --------------------------------------------------

# Everything CLI Shorteners
# Regex search (e.g., evt "regex:^Project.*\.docx$")
function evt { es.exe "regex:$args" }

# Simple keyword search
function ev { es.exe @args }

# Match whole file names
function evf { es.exe "name:$args" }

# Limit to folders only
function evd { es.exe "folder:$args" }

# Limit to files only
function evfl { es.exe "file:$args" }

# Search with size filter (e.g., evs "size:>1mb *.mp4")
function evs { es.exe $args }

# Open first result in Explorer
function evo { explorer (es.exe $args)[0] }

# Change Directory to first result
function evcd { Set-Location (es.exe "folder:$args" | Select-Object -First 1) }

# Show count only
function evc { es.exe -get-result-count $args }

# Search by date modified (e.g., evm "dm:last30days *.log")
function evm { es.exe "dm:$args" }

# Search with full path matching
function evp { es.exe "path:$args" }

# __________________________________________________

# Pure Aliases
# --------------------------------------------------

Set-Alias -Name wherec -Value Get-Command

Clear-Host 
