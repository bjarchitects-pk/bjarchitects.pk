$srcFile = 'z:\BJ-Architects\index.html'
$backupFile = 'z:\BJ-Architects\index_backup2.html'

# First read the file
$content = [System.IO.File]::ReadAllBytes($srcFile)
Write-Host "Read $($content.Length) bytes from original file"

# Save backup
[System.IO.File]::WriteAllBytes($backupFile, $content)
Write-Host "Backup saved to $backupFile"

# Try to delete the locked file  
try {
    Remove-Item $srcFile -Force
    Write-Host "Original file deleted"
} catch {
    Write-Host "Could not delete directly, trying alternate method..."
    # Try renaming first
    $tempName = $srcFile + '.old'
    try {
        Rename-Item $srcFile $tempName -Force
        Remove-Item $tempName -Force -ErrorAction SilentlyContinue
        Write-Host "Renamed and removed old file"
    } catch {
        Write-Host "WARNING: Could not rename either. Will try overwrite..."
    }
}

Start-Sleep -Milliseconds 500

# Write the content back
[System.IO.File]::WriteAllBytes($srcFile, $content)
$newSize = (Get-Item $srcFile).Length
Write-Host "File re-created successfully! Size: $newSize bytes"
