# ============================================================
# LOG
# ============================================================
$LogPath = Join-Path $PSScriptRoot "install.log"

Start-Transcript -Path $LogPath -Append

# ============================================================
# CONFIG
# ============================================================
$BaseUrl = "https://raw.githubusercontent.com/Luckynours/PowerBGInfoPCI-COMPLIANT/main.ps1"

$DataPath = "C:\ProgramData\PowerBGInfo"
$WallpaperPath = "$DataPath\img19-resize.jpg"

# ============================================================
# DOSSIERS
# ============================================================
if (!(Test-Path $DataPath)) {
    New-Item -ItemType Directory -Path $DataPath -Force
}

# ============================================================
# DOWNLOAD
# ============================================================
Invoke-WebRequest "$BaseUrl/Set-WallpaperPowerBGInfoPCI-COMPLIANT.ps1" -OutFile "$DataPath\Set-WallpaperPowerBGInfoPCI-COMPLIANT.ps1"
Invoke-WebRequest "$BaseUrl/Set-ScheduledTaskPowerBGInfoPCI-COMPLIANT.ps1" -OutFile "$DataPath\Set-ScheduledTaskPowerBGInfoPCI-COMPLIANT.ps1"
Invoke-WebRequest "$BaseUrl/img19-resize.jpg" -OutFile $WallpaperPath

# ============================================================
# CREATE SCHEDULED TASK
# ============================================================
& "$DataPath\Set-ScheduledTaskPowerBGInfoPCI-COMPLIANT.ps1"

# ============================================================
# FIRST RUN
# ============================================================
& "$DataPath\Set-WallpaperPowerBGInfoPCI-COMPLIANT.ps1"

Stop-Transcript
