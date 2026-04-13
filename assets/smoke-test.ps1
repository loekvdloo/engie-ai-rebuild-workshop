param(
    [string]$ApiBase = "http://localhost:8080"
)

$envelopePath = Join-Path $PSScriptRoot "test-envelope.json"
$payload = Get-Content $envelopePath -Raw

Write-Host "Posting workshop envelope to $ApiBase/api/messages" -ForegroundColor Cyan

$response = Invoke-RestMethod -Method Post -Uri "$ApiBase/api/messages" -ContentType "application/json" -Body $payload
$response | ConvertTo-Json -Depth 5

if ($response.status -eq "Delivered") {
    Write-Host "Smoke test passed" -ForegroundColor Green
    exit 0
}

Write-Host "Smoke test returned non-delivered status" -ForegroundColor Yellow
exit 1
