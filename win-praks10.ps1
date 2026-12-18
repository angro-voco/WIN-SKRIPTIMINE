# Harjutus 10 (Practice 10): Do Until loop

$count = 0

do {
    $procCount = @(Get-Process -Name "notepad" -ErrorAction SilentlyContinue).Count
    if ($procCount -gt 0) {
        Write-Host "Notepad is running"
        $count++
        Start-Sleep -Seconds 1
    }
} until ($procCount -eq 0)

Write-Host $count
if ($count -eq 0) {
    Write-Host "Ühtegi töötavat Notepadi ei leitud. Ava Notepad ja käivita skript uuesti." -ForegroundColor Yellow
}
