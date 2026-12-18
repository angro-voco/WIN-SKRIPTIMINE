# Harjutus 4 (Practice 4): If/Then

# i. Kahe arvu võrdlemine
[double]$value1 = Read-Host "Enter the first value"
[double]$value2 = Read-Host "Enter the second value"

if ($value1 -gt $value2) {
    Write-Host "The higher number is : $value1"
} elseif ($value2 -gt $value1) {
    Write-Host "The higher number is : $value2"
} else {
    Write-Host "The numbers are equal : $value1"
}

Write-Host ""

# ii. Riikide valikumenüü ja pealinnad
Write-Host "Select Country :" -ForegroundColor Yellow
Write-Host "1: India" -ForegroundColor Cyan
Write-Host "2: Australia" -ForegroundColor Cyan
Write-Host "3: China" -ForegroundColor Cyan

$choice = Read-Host "Please select country (1-3)"

if ($choice -eq "1") {
    Write-Host "India's capital is New Delhi" -ForegroundColor Green
} elseif ($choice -eq "2") {
    Write-Host "Australia's capital is Canberra" -ForegroundColor Green
} elseif ($choice -eq "3") {
    Write-Host "China's capital is Beijing" -ForegroundColor Green
} else {
    Write-Host "wrong choice" -ForegroundColor Red
}
