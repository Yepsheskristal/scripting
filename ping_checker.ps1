$HostsFile = "computers.txt"
$LogFile = "ping_results.log"

if (-Not (Test-Path $HostsFile)) {
    Write-Host "Missing file: $HostsFile. Please add hostnames or IP addresses."
    exit
}

Clear-Content -Path $LogFile -ErrorAction SilentlyContinue

Get-Content $HostsFile | ForEach-Object {
    $computer = $_.Trim()
    if ($computer) {
        Write-Host "Checking connectivity for $computer..."
        if (Test-Connection -ComputerName $computer -Count 1 -Quiet) {
            Add-Content -Path $LogFile -Value "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') - $computer responded successfully"
        } else {
            Add-Content -Path $LogFile -Value "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') - $computer did not respond"
        }
    }
}

Write-Host "Connectivity check complete. Results saved in $LogFile"
