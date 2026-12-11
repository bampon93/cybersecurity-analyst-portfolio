[CmdletBinding()]
param(
    [Parameter()]
    [string]$InputPath = (Join-Path $PSScriptRoot '..\..\data\windows-security-events.csv')
)

if (-not (Test-Path -LiteralPath $InputPath -PathType Leaf)) {
    throw "Input CSV not found: $InputPath"
}

$rows = @(Import-Csv -LiteralPath $InputPath)
$requiredColumns = @('Timestamp', 'EventID', 'Computer', 'Account', 'IpAddress', 'Activity')
$availableColumns = @()
if ($rows.Count -gt 0) {
    $availableColumns = @($rows[0].PSObject.Properties.Name)
}
$missingColumns = @($requiredColumns | Where-Object { $_ -notin $availableColumns })
if ($missingColumns.Count -gt 0) {
    throw "CSV is missing required columns: $($missingColumns -join ', ')"
}

$timeline = foreach ($row in $rows) {
    $parsedTime = [DateTimeOffset]::Parse(
        $row.Timestamp,
        [Globalization.CultureInfo]::InvariantCulture
    )

    $priority = switch ($row.EventID) {
        '1102' { 'High'; break }
        '4720' { 'High'; break }
        '4732' { 'High'; break }
        '4728' { 'High'; break }
        '4688' { 'Review'; break }
        '4625' { 'Review'; break }
        default { 'Context' }
    }

    [PSCustomObject]@{
        Timestamp = $parsedTime.ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
        Priority  = $priority
        EventID   = $row.EventID
        Computer  = $row.Computer
        Account   = $row.Account
        IpAddress = $row.IpAddress
        Activity  = $row.Activity
    }
}

$timeline | Sort-Object -Property Timestamp