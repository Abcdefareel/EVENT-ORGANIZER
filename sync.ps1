# ====================================================
# J-BANK OPTIMIZED SYNC ENGINE (v2.0)
# ====================================================

$projectDir = Get-Location
$tomcatDir = Join-Path (Split-Path $projectDir -Parent) "tomcat-11"
$tomcatAppDir = Join-Path $tomcatDir "webapps\app"

# --- AUTO-TERMINATE LOGIC ---
# Dapatkan PID dari proses pemanggil (CMD/Build.bat)
$myPid = $pid
$parentProcess = Get-CimInstance Win32_Process -Filter "ProcessId = $myPid" | ForEach-Object { 
    Get-CimInstance Win32_Process -Filter "ProcessId = $($_.ParentProcessId)" 
}
$parentPid = $parentProcess.ProcessId
Write-Host "[HOT-RELOAD] Monitoring started (Parent PID: $parentPid)..." -ForegroundColor Cyan


function Trigger-Browser-Reload {
    $reloadFile = Join-Path $tomcatAppDir "reload.txt"
    Get-Date -Format "yyyyMMddHHmmss" | Out-File -FilePath $reloadFile -NoNewline -Encoding ASCII
}

function Rebuild-Java {
    param($TriggerFile)
    # Debounce for Auto-save
    Start-Sleep -Milliseconds 150
    
    if ($TriggerFile) {
        Write-Host "[$(Get-Date -Format 'HH:mm:ss')] [BACKEND] Detected change: $(Split-Path $TriggerFile -Leaf)" -ForegroundColor Cyan
    }

    $localBin = Join-Path $projectDir "WEB-INF\classes\compile-web"
    $tomcatBin = Join-Path $tomcatAppDir "WEB-INF\classes"
    
    # Fast gathering using .NET
    $sources = [System.IO.Directory]::GetFiles("$projectDir\src", "*.java", "AllDirectories")
    $sources | ForEach-Object { "`"$($_.Replace('\', '/'))`"" } | Out-File -FilePath sources_dev.tmp -Encoding ASCII
    
    $cp = "WEB-INF\lib\*;WEB-INF\classes\compile-web"
    & javac -cp $cp -d $localBin -encoding UTF-8 "@sources_dev.tmp"
    $res = $LASTEXITCODE
    Remove-Item sources_dev.tmp -ErrorAction SilentlyContinue
    
    if ($res -eq 0) {
        # Instant sync
        xcopy /Y /Q /E "$localBin\*" "$tomcatBin\" | Out-Null
        
        # Touch web.xml for context reload
        $webXml = Join-Path $tomcatAppDir "WEB-INF\web.xml"
        if (Test-Path $webXml) { (Get-Item $webXml).LastWriteTime = Get-Date }
        
        Write-Host "[$(Get-Date -Format 'HH:mm:ss')] [BACKEND] Updated & Reloaded." -ForegroundColor Green
        Trigger-Browser-Reload
    } else {
        Write-Host "[$(Get-Date -Format 'HH:mm:ss')] [BACKEND] Compilation Error!" -ForegroundColor Red
    }
}

# FS Watcher
$watcher = New-Object System.IO.FileSystemWatcher -ArgumentList $projectDir
$watcher.IncludeSubdirectories = $true
$watcher.EnableRaisingEvents = $true

$action = {
    $path = $Event.SourceEventArgs.FullPath
    $ext = [System.IO.Path]::GetExtension($path).ToLower()
    
    if ($path -match "WEB-INF\\classes" -or $path -match "sources.*\.tmp" -or $path -match "\.git") { return }

    if ($ext -eq ".java") { 
        Rebuild-Java -TriggerFile $path
    } elseif ($ext -match "\.jsp$|\.html$|\.css$|\.js$") {
        $relativePath = $path.Replace($projectDir.Path, "").TrimStart("\")
        $destFile = Join-Path $tomcatAppDir $relativePath
        $destDir = Split-Path $destFile -Parent
        if (!(Test-Path $destDir)) { New-Item -ItemType Directory -Path $destDir -Force | Out-Null }
        Copy-Item -Path $path -Destination $destFile -Force
        
        Write-Host "[$(Get-Date -Format 'HH:mm:ss')] [FRONTEND] Synced: $relativePath" -ForegroundColor Yellow
        Trigger-Browser-Reload
    }
}

Register-ObjectEvent $watcher "Changed" -Action $action | Out-Null
Register-ObjectEvent $watcher "Created" -Action $action | Out-Null

Write-Host "Watcher is active. Ready for code changes." -ForegroundColor Gray
while ($true) { 
    Start-Sleep 1 
    # Cek apakah Parent (CMD) masih hidup
    if (!(Get-Process -Id $parentPid -ErrorAction SilentlyContinue)) {
        Write-Host "[HOT-RELOAD] Parent process died. Cleaning up..." -ForegroundColor Red
        $watcher.Dispose()
        exit
    }
}
