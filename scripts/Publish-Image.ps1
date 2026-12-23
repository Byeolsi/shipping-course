$ErrorActionPreference = 'Stop'
$courseCommit = git rev-parse HEAD
if ($LASTEXITCODE -ne 0) { throw 'Cannot read checked-out Git commit.' }
$courseImage = "localhost:15000/shipping:$courseCommit"
docker build -t $courseImage --build-arg "REVISION=$courseCommit" .
if ($LASTEXITCODE -ne 0) { throw 'Docker build failed.' }
docker push $courseImage
if ($LASTEXITCODE -ne 0) { throw 'Docker push failed.' }
$courseRef = docker image inspect $courseImage --format '{{index .RepoDigests 0}}'
if ($LASTEXITCODE -ne 0 -or $courseRef -notmatch '@sha256:[0-9a-f]{64}$') { throw 'Registry digest was not found.' }
Set-Content -LiteralPath .course-image -Value $courseRef -Encoding ascii
Write-Output "IMAGE_REF=$courseRef"
