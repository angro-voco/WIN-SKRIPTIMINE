# Harjutus 2 (Practice 2): Hashtable

$hash1 = [ordered]@{
    "John" = 12
    "Joe"  = 20
    "Mary" = 18
}

$hash2 = [ordered]@{
    "John" = 100
    "Joe"  = 120
    "Mary" = 150
}

$hash3 = [ordered]@{}
foreach ($name in $hash1.Keys) {
    $hash3[$name] = $hash1[$name] * $hash2[$name]
}

Write-Host "Hashtable 3 (Salary):" -ForegroundColor Cyan
$hash3.GetEnumerator() | ForEach-Object {
    [PSCustomObject]@{
        Name   = $_.Key
        Salary = $_.Value
    }
} | Format-Table -AutoSize
