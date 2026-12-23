$ErrorActionPreference = 'Stop'
$env:GIT_TERMINAL_PROMPT = '0'
if ($env:COURSE_GITOPS_REPO -notmatch '^https://github\.com/[^/]+/[^/]+$') { throw 'Set COURSE_GITOPS_REPO to the HTTPS URL of the practice repo.' }
$courseRef = (Get-Content -LiteralPath .course-image -Raw).Trim()
if ($courseRef -notmatch '^localhost:15000/shipping@sha256:[0-9a-f]{64}$') { throw 'Invalid course image reference.' }
$scratch = Join-Path $env:TEMP ('course-gitops-' + [guid]::NewGuid().ToString('N'))
git clone --branch main --single-branch $env:COURSE_GITOPS_REPO $scratch
if ($LASTEXITCODE -ne 0) { throw 'Cannot clone practice GitOps repository.' }
$manifest = (Get-Content -LiteralPath k8s/deployment.yaml -Raw).Replace('IMAGE_REF', $courseRef)
Set-Content -LiteralPath (Join-Path $scratch 'apps/shipping/deployment.yaml') -Value $manifest -Encoding ascii
git -C $scratch add -- apps/shipping/deployment.yaml
if ($LASTEXITCODE -ne 0) { throw 'Cannot stage manifest.' }
git -C $scratch diff --cached --quiet
if ($LASTEXITCODE -eq 0) { Write-Output 'GitOps manifest already current.'; return }
if ($LASTEXITCODE -ne 1) { throw 'Cannot inspect staged deployment manifest.' }
git -C $scratch -c user.name='Jenkins Course' -c user.email='lab@example.invalid' commit -m 'chore(delivery): publish verified shipping image'
if ($LASTEXITCODE -ne 0) { throw 'Cannot commit GitOps manifest.' }
git -C $scratch push origin main
if ($LASTEXITCODE -ne 0) { throw 'Cannot push GitOps manifest.' }
