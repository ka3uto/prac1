param(
    [string]$RemoteUrl = "",
    [string]$StudentName = "student01"
)

$ErrorActionPreference = "Stop"

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Error "Git not found! Install Git for Windows (https://git-scm.com/download/win) and restart your terminal."
    exit 1
}

Set-Location $PSScriptRoot

if (-not (Test-Path ".git")) {
    git init -b main
    Write-Host "Initialized Git repository on branch main."
}

git add .
git diff --cached --quiet
if ($LASTEXITCODE -ne 0) {
    git commit -m "chore(repo): initialize devops-course-2026 repository structure"
}

$existingTag = git tag -l "v0.1.0"
if (-not $existingTag) {
    git tag -a v0.1.0 -m "Initial repository structure"
}

if ($RemoteUrl -ne "") {
    $hasOrigin = git remote | Select-String -Pattern "^origin$" -Quiet
    if ($hasOrigin) {
        git remote set-url origin $RemoteUrl
    } else {
        git remote add origin $RemoteUrl
    }
    git push -u origin main --tags
    Write-Host "Pushed main and tag v0.1.0 to $RemoteUrl"
}

$branch = "feature/$StudentName"
$branchExists = git branch --list $branch
if ($branchExists) {
    git checkout $branch
} else {
    git checkout -b $branch
}

$studentDir = Join-Path "students" $StudentName
New-Item -ItemType Directory -Force -Path $studentDir | Out-Null

$readmeContent = @"
# $StudentName

Workspace directory for ``$StudentName`` in DevOps Course 2026.

## Checklist
- [x] Clone repository and create branch ``$branch``
- [x] Add student directory and README
- [ ] Create Pull Request and pass Code Review
- [ ] Merge into ``main``
"@

Set-Content -Path (Join-Path $studentDir "README.md") -Value $readmeContent -Encoding UTF8

git add $studentDir
git diff --cached --quiet
if ($LASTEXITCODE -ne 0) {
    git commit -m "feat(${StudentName}): add ${StudentName} directory and README"
}

if ($RemoteUrl -ne "") {
    git push -u origin $branch
    Write-Host "Branch $branch pushed to $RemoteUrl. Now open a Pull Request to main on GitHub!"
} else {
    Write-Host "Done locally! Branch $branch created. Add a remote and push when ready."
}
