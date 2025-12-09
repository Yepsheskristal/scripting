$OutputFile = "$HOME/SystemCPU_Log.txt"

if (!(Test-Path $OutputFile)) {
    New-Item -ItemType File -Path $OutputFile -Force
}

"CPU monitoring started at $(Get-Date)" | Out-File -FilePath $OutputFile -Append

while ($true) {
    $usage = (top -bn 1 | grep "Cpu(s)" | awk '{print $2 + $4}')
    $timeStamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $logEntry = "$timeStamp - Current CPU load: $usage%"

    Write-Output $logEntry
    $logEntry | Out-File -FilePath $OutputFile -Append

    Start-Sleep -Seconds 5
}
