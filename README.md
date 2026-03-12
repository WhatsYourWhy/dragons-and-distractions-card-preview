# Dragons & Distractions Card Preview

This folder is a publish-ready GitHub Pages package for the off-repo card preview.

## What it is

- A static review site for the finished card deck
- Safe to publish separately from the main `dragons-and-distractions-site` repo
- Ready for a dedicated GitHub Pages preview repo

## Publish flow

1. Authenticate GitHub CLI on this machine:

```powershell
gh auth login
```

2. Run the publisher:

```powershell
powershell -ExecutionPolicy Bypass -File C:\Users\Justin\dnd-card-kit\preview\PUBLISH_PREVIEW_REPO.ps1
```

## Default repo target

The publisher script uses:

- Repository name: `dragons-and-distractions-card-preview`
- Visibility: public

You can override the name:

```powershell
powershell -ExecutionPolicy Bypass -File C:\Users\Justin\dnd-card-kit\preview\PUBLISH_PREVIEW_REPO.ps1 -RepoName my-preview-repo
```

## Notes

- This preview is intentionally separate from the main site repo.
- The preview repo includes its own GitHub Pages workflow.
- The main site remains untouched until you explicitly decide to integrate the cards there.
