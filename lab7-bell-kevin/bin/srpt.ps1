#!/usr/bin/env pwsh
# Kevin Bell
# Lab 7 - PowerShell Search and Report
# CS 3030 - Scripting Languages

# Check if the folder argument is provided
if ($args.Length -ne 1) {
    Write-Host "Usage: srpt.ps1 FOLDER"
    exit 1
}

# Start execution time
$startTime = Get-Date

# Get the folder path from the command line argument
$folderPath = $args[0]

# Retrieve all file system objects in the specified folder
$fileSystemObjects = Get-ChildItem -Recurse -Path $folderPath

# Initialize counters
$directoryCount = 0
$fileCount = 0
$symLinkCount = 0
$oldFileCount = 0
$largeFileCount = 0
$graphicsFileCount = 0
$tempFileCount = 0
$executableFileCount = 0
$totalFileSize = 0

# Calculate the date 365 days ago
$oldDateThreshold = (Get-Date).AddDays(-365)

# Iterate through each file system object
foreach ($f in $fileSystemObjects) {
    if ($f.GetType().Name -eq "DirectoryInfo") {
        # Count directories (excluding the root folder)
        if ($f.FullName -ne $folderPath) {
            $directoryCount++
        }
    } elseif ($f.GetType().Name -eq "FileInfo") {
        # Check for symbolic links
        if ($f.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
            # Count symbolic links
            $symLinkCount++
        } else {
            # Count regular files
            $fileCount++

            # Count total file size (excluding symbolic links)
            $totalFileSize += $f.Length

            # Check for old files
            if ($f.LastWriteTime -lt $oldDateThreshold) {
                $oldFileCount++
            }

            # Check for large files
            if ($f.Length -gt 500000) {
                $largeFileCount++
            }

            # Check for graphics files
            if ($f.Name -match '\.jpg$|\.gif$|\.bmp$') {
                $graphicsFileCount++
            }

            # Check for temporary files
            if ($f.Name -match '\.o$') {
                $tempFileCount++
            }

            # Check for executable files
            if ($f.Name -match '\.bat$|\.ps1$|\.exe$') {
                $executableFileCount++
            }
        }
    }
}

# End execution time
$endTime = Get-Date
$executionTime = ($endTime - $startTime).TotalSeconds

# Get today's date and hostname
$todaysDate = (Get-Date).ToString("ddd MMM dd HH:mm:ss 'MDT' yyyy")
$hostname = & hostname

# Print the report
Write-Host "SearchReport $hostname $folderPath $todaysDate"
Write-Host "Directories $($directoryCount.ToString("N0"))"
Write-Host "Files $($fileCount.ToString("N0"))"
Write-Host "Sym links $($symLinkCount.ToString("N0"))"
Write-Host "Old files $($oldFileCount.ToString("N0"))"
Write-Host "Large files $($largeFileCount.ToString("N0"))"
Write-Host "Graphics files $($graphicsFileCount.ToString("N0"))"
Write-Host "Temporary files $($tempFileCount.ToString("N0"))"
Write-Host "Executable files $($executableFileCount.ToString("N0"))"
Write-Host "TotalFileSize $($totalFileSize.ToString("N0"))"
Write-Host "Execution time $($executionTime.ToString("N0")) seconds"

# Exit with code 0 after successful execution
exit 0
