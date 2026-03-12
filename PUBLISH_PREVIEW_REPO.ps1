param(
  [string]$RepoName = "dragons-and-distractions-card-preview",
  [string]$Owner = "WhatsYourWhy"
)

$ErrorActionPreference = "Stop"

$root = "C:\Users\Justin\dnd-card-kit\preview"
Set-Location $root
$fullRepo = "$Owner/$RepoName"

$authOk = $false
try {
  gh auth status | Out-Null
  $authOk = $true
} catch {
  throw "GitHub CLI is not authenticated. Run 'gh auth login' and then rerun this script."
}

if (-not (Test-Path ".git")) {
  git init -b main | Out-Null
}

git add .

$status = git status --porcelain
if ($status) {
  try {
    git commit -m "Publish card preview site" | Out-Null
  } catch {
    # No-op if there is nothing new or commit metadata already exists unexpectedly
  }
}

$repoViewOk = $false
try {
  gh repo view $fullRepo | Out-Null
  $repoViewOk = $true
} catch {
  $repoViewOk = $false
}

if (-not $repoViewOk) {
  gh repo create $fullRepo --public --source . --remote origin --push
} else {
  $remoteUrl = "https://github.com/$fullRepo.git"
  $originExists = $false
  try {
    git remote get-url origin | Out-Null
    $originExists = $true
  } catch {
    $originExists = $false
  }

  if (-not $originExists) {
    git remote add origin $remoteUrl
  }

  git push -u origin main
}

Write-Host ""
Write-Host "Preview repo published."
Write-Host "Check the Actions tab in https://github.com/$fullRepo for the Pages deployment URL."
