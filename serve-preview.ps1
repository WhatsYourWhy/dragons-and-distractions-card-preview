$ErrorActionPreference = "Stop"

$root = "C:\Users\Justin\dnd-card-kit\preview"
Set-Location $root

python -m http.server 4173
