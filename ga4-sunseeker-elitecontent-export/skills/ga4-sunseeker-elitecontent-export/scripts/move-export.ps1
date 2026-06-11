param(
    [Parameter(Mandatory = $true)]
    [string]$StartLabel,

    [Parameter(Mandatory = $true)]
    [string]$EndLabel,

    [string]$TargetDir = "D:\Cursor 自动化结果存放位置\Cursor GA4-导出数据",
    [string]$DownloadsDir = "$env:USERPROFILE\Downloads",
    [int]$WaitSeconds = 5
)

if (-not (Test-Path -LiteralPath $TargetDir)) {
    New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null
}

Start-Sleep -Seconds $WaitSeconds

$csv = Get-ChildItem -Path $DownloadsDir -Filter "*.csv" |
    Sort-Object LastWriteTime -Descending |
    Select-Object -First 1

if (-not $csv) {
    Write-Error "No CSV found in Downloads: $DownloadsDir"
    exit 1
}

$newName = "GA4 Sunseeker EliteContent - ${StartLabel}-${EndLabel}.csv"
$dest = Join-Path $TargetDir $newName

Move-Item -LiteralPath $csv.FullName -Destination $dest -Force

$item = Get-Item -LiteralPath $dest
Write-Output "MOVED: $($item.FullName)"
Write-Output "SIZE: $($item.Length)"
Write-Output "TIME: $($item.LastWriteTime)"
