<#
.SYNOPSIS
    Convert all image-based PDFs in a folder into searchable PDFs using OCR.

.DESCRIPTION
    Uses pdftoppm (Poppler) to convert PDF pages to images,
    then uses Tesseract OCR (Hindi + English) to generate searchable PDFs.

.REQUIREMENTS
    - Tesseract OCR available in PATH
    - Poppler (pdftoppm) available in PATH
    - PowerShell 5.1 or later

.PARAMETER FolderPath
    Path to the folder containing PDF files.

.PARAMETER DPI
    Image resolution for OCR (default: 250).

.EXAMPLE
    .\ocr-pdf-folder.ps1 "C:\docs\pdfs"

.EXAMPLE
    .\ocr-pdf-folder.ps1 "C:\docs\pdfs" -DPI 300
#>

param (
    [Parameter(Mandatory = $true)]
    [string]$FolderPath,

    [int]$DPI = 250
)

# ------------------ VALIDATION ------------------

if (!(Test-Path $FolderPath)) {
    Write-Error "Folder does not exist: $FolderPath"
    exit 1
}

if (!(Get-Command tesseract -ErrorAction SilentlyContinue)) {
    Write-Error "Tesseract is not available in PATH."
    exit 1
}

if (!(Get-Command pdftoppm -ErrorAction SilentlyContinue)) {
    Write-Error "pdftoppm is not available in PATH."
    exit 1
}

Set-Location $FolderPath

$pdfFiles = Get-ChildItem *.pdf
if ($pdfFiles.Count -eq 0) {
    Write-Warning "No PDF files found in folder."
    exit 0
}

Write-Host "Found $($pdfFiles.Count) PDF file(s)." -ForegroundColor Green

# ------------------ PROCESS ------------------

foreach ($pdf in $pdfFiles) {

    $baseName = $pdf.BaseName
    Write-Host "`nProcessing: $($pdf.Name)" -ForegroundColor Cyan

    # Step 1: PDF -> Images
    pdftoppm -r $DPI "$($pdf.FullName)" "$baseName"

    # Step 2: Create image list for Tesseract
    Get-ChildItem "$baseName-*.ppm" |
        Sort-Object Name |
        Select-Object -ExpandProperty Name |
        Set-Content images.txt

    # Step 3: OCR -> Searchable PDF
    tesseract images.txt "$baseName-searchable" `
        -l hin+eng `
        --oem 1 `
        --psm 6 `
        pdf

    # Step 4: Cleanup
    Remove-Item "$baseName-*.ppm"
    Remove-Item images.txt

    Write-Host "Created: $baseName-searchable.pdf" -ForegroundColor Yellow
}

Write-Host "`nAll PDFs converted successfully ✔️" -ForegroundColor Green
