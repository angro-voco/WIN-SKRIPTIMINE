# Harjutus 8 (Practice 8): While loop

$started = $false

while (@(Get-Process -Name "notepad" -ErrorAction SilentlyContinue).Count -gt 0) {
    $started = $true
    Write-Host "Notepad is running"
    Start-Sleep -Seconds 1
}

if ($started) {
    Write-Host "Notepad suleti - tsükkel lõppes." -ForegroundColor Green
} else {
    Write-Host "Ühtegi töötavat Notepadi ei leitud. Ava Notepad ja käivita skript uuesti." -ForegroundColor Yellow
}
