$ErrorActionPreference = "Stop"

$BaseDir = "$env:LOCALAPPDATA\pdf-ocr"
$BinDir  = "$BaseDir\bin"

Write-Host "Installing PDF OCR Tool..." -ForegroundColor Cyan

# Create directories
New-Item -ItemType Directory -Force -Path $BinDir | Out-Null

# URLs (CHANGE USERNAME + REPO)
$TesseractUrl = "https://github.com/<your-username>/pdf-ocr-searchable/releases/latest/download/tesseract.zip"
$PopplerUrl   = "https://github.com/<your-username>/pdf-ocr-searchable/releases/latest/download/poppler.zip"
$ScriptUrl    = "https://raw.githubusercontent.com/hassaan442/pdf-ocr-searchable/main/ocr-pdf-folder.ps1"

# Download
Write-Host "Downloading dependencies..."
Invoke-WebRequest $TesseractUrl -OutFile "$BaseDir\tesseract.zip"
Invoke-WebRequest $PopplerUrl   -OutFile "$BaseDir\poppler.zip"
Invoke-WebRequest $ScriptUrl    -OutFile "$BaseDir\ocr.ps1"

# Extract
Write-Host "Extracting..."
Expand-Archive "$BaseDir\tesseract.zip" "$BaseDir\tesseract" -Force
Expand-Archive "$BaseDir\poppler.zip"   "$BaseDir\poppler"   -Force

# Create launcher command
$Cmd = @"
@echo off
set BASEDIR=$BaseDir
set PATH=%BASEDIR%\tesseract;%BASEDIR%\poppler\Library\bin;%PATH%
powershell -ExecutionPolicy Bypass -File "%BASEDIR%\ocr.ps1" %*
"@

$CmdPath = "$BinDir\pdf-ocr.cmd"
$Cmd | Out-File $CmdPath -Encoding ASCII

# Add to PATH (User-level, no admin)
$CurrentPath = [Environment]::GetEnvironmentVariable("PATH", "User")
if ($CurrentPath -notlike "*$BinDir*") {
    [Environment]::SetEnvironmentVariable(
        "PATH",
        "$CurrentPath;$BinDir",
        "User"
    )
}

Write-Host "`n✅ Installation complete!" -ForegroundColor Green
Write-Host "Restart your terminal, then run:"
Write-Host "pdf-ocr C:\path\to\pdfs" -ForegroundColor Yellow
