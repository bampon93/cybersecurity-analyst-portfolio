[CmdletBinding()]
param(
    [Parameter()]
    [string]$Path = (Join-Path $PSScriptRoot '..\..\data\windows-security-events.csv')
)

if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
    throw "CSV file not found: $Path"
}

$events = Import-Csv -LiteralPath $Path
if (-not $events -or -not ($events[0].PSObject.Properties.Name -contains 'EventID')) {
    throw 'Input must be a CSV with an EventID column.'
}

$countsByEventId = @(
    $events |
        Group-Object -Property EventID |
        Sort-Object -Property Name |
        ForEach-Object {
            [PSCustomObject]@{
                EventID = $_.Name
                Count   = $_.Count
            }
        }
)

$failedLogons = @(
    $events |
        Where-Object { $_.EventID -eq '4625' } |
        Group-Object -Property Account, IpAddress |
        Sort-Object -Property Count -Descending |
        ForEach-Object {
            [PSCustomObject]@{
                Account   = $_.Group[0].Account
                IpAddress = $_.Group[0].IpAddress
                Count     = $_.Count
            }
        }
)

$highInterestIds = @('1102', '4720', '4732', '4688')
$highInterestEvents = @(
    $events |
        Where-Object { $_.EventID -in $highInterestIds } |
        Select-Object Timestamp, EventID, Computer, Account, IpAddress, Activity
)

$summary = [PSCustomObject]@{
    InputFile             = (Resolve-Path -LiteralPath $Path).Path
    TotalEvents           = $events.Count
    CountsByEventID       = $countsByEventId
    FailedLogonsByAccount = $failedLogons
    HighInterestEvents    = $highInterestEvents
}

$summary | ConvertTo-Json -Depth 5