$ErrorActionPreference = 'Stop'
$kube = $env:COURSE_KUBECONFIG
if (-not $kube -or -not (Test-Path -LiteralPath $kube)) { throw 'Set COURSE_KUBECONFIG on the Windows agent.' }
$courseRef = (Get-Content -LiteralPath .course-image -Raw).Trim()
if ($courseRef -notmatch '^localhost:15000/shipping@sha256:[0-9a-f]{64}$') { throw 'Invalid course image reference.' }
$namespace = kubectl --kubeconfig $kube --context kind-mid-course get namespace mid-course --ignore-not-found -o name
if ($LASTEXITCODE -ne 0) { throw 'Cannot reach the course cluster.' }
if (-not $namespace) {
    kubectl --kubeconfig $kube --context kind-mid-course create namespace mid-course
    if ($LASTEXITCODE -ne 0) { throw 'Cannot create lab namespace.' }
}
$manifest = (Get-Content -LiteralPath k8s/deployment.yaml -Raw).Replace('IMAGE_REF', $courseRef)
$manifest | kubectl --kubeconfig $kube --context kind-mid-course -n mid-course apply -f -
if ($LASTEXITCODE -ne 0) { throw 'Manifest apply failed.' }
kubectl --kubeconfig $kube --context kind-mid-course -n mid-course rollout status deployment/shipping --timeout=70s
if ($LASTEXITCODE -ne 0) { throw 'Kubernetes rollout failed. Check Pod events.' }
Write-Output "DEPLOYED $courseRef"
