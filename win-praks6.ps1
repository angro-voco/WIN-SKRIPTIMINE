# Harjutus 6 (Practice 6): ForEach() loop ja CSV import/eksport

$baseDir = if ($PSScriptRoot) { $PSScriptRoot } else { (Get-Location).Path }
$inputCsv = Join-Path $baseDir "students.csv"
$outputCsv = Join-Path $baseDir "students_result.csv"

if (-not (Test-Path $inputCsv)) {
    @("Name,Age", "John,8", "Joe,12", "Mary,7", "Tom,15", "Lily,16", "Emily,9") |
        Set-Content -Path $inputCsv -Encoding UTF8
}

$csv = Import-Csv -Path $inputCsv
$result = @(foreach ($c in $csv) {
    $age = [int]$c.Age
    $school = if ($age -ge 4 -and $age -le 10) {
        "Junior"
    } elseif ($age -ge 11 -and $age -le 17) {
        "Senior"
    } else {
        "Other"
    }

    [PSCustomObject]@{
        Name   = $c.Name
        School = $school
    }
})

$result | Format-Table -AutoSize
$result | Export-Csv -Path $outputCsv -NoTypeInformation -Encoding UTF8
Write-Host "Tulemus eksporditud faili: $outputCsv" -ForegroundColor Green
