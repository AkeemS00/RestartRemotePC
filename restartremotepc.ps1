# Populate pc.txt with the hostnames you wish to restart.
# Script must be run as admin.

# Pulls in list of hostnames from txt file.
$PCList = Get-Content '.\pc.txt'

foreach ($computer in $PCList) {
    # Current action.
    Write-Host "Attempting to restart $computer..."

    try {
        # Restart command with force and ErrorAction stop parameters.
        Restart-Computer -ComputerName $computer -Force -ErrorAction Stop
        
        # Prints successful restart.
        Write-Host "Successfully sent restart command to $computer." -ForegroundColor Green
    }
    catch {
        # Prints error message with details
        Write-Host "Failed to restart $computer. Error: $_" -ForegroundColor Red
    }
    # Blank line for better readability.
    Write-Host "" 
}

#akeem.smiley, 2025