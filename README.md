# PDF OCR Searchable (PowerShell)

Convert image-based PDFs into **searchable PDFs** using **Tesseract OCR** and **Poppler (pdftoppm)**.

This tool is designed for scanned documents such as voter lists, forms, and archives.
It runs **fully offline** and requires **no manual dependency installation**.

## ✨ Features

- Converts all image-based PDFs in a folder
- Produces fully searchable PDFs (Ctrl + F works)
- Supports **Hindi + English** OCR
- Works on **Windows**
- No manual dependency installation
- Powershell 5.1+
- Offline processing (no file uploads)

## 🚀 One-Line Install (Windows)

Open **PowerShell** and run:

```powershell
iwr https://raw.githubusercontent.com/hassaan442/pdf-ocr-searchable/main/install.ps1 -UseBasicParsing | iex
```

## ▶️ After installation:

Restart the terminal and run the command from anywhere:

```powershell
pdf-ocr "C:\path\to\your\pdfs"
```

## 🔍 What the Installer Does

The installer script performs the following steps:

- Downloads portable builds of **Tesseract OCR** and **Poppler**
- Installs them under the user profile:
  - `%LOCALAPPDATA%\pdf-ocr`
- Creates a global command: `pdf-ocr`
- No administrator privileges required
- No system files modified


## ▶️ Usage Examples

Convert all PDFs in a folder:

```powershell
pdf-ocr "C:\path\to\pdfs"
```

## 📂 Output

For each input file:

example.pdf → example-searchable.pdf



## 📦 Requirements (Handled by Installer)

- Tesseract OCR
- Poppler (pdftoppm)

> End users do **not** need to install these manually when using the bootstrap installer.

## 🛠 Script Usage (Direct)

If dependencies are already in PATH:

```powershell
.\ocr-pdf-folder.ps1 "C:\path\to\pdfs"
```

## ❌ Uninstall Instructions (VERY IMPORTANT)

To remove the tool completely:

```powershell
Remove-Item "$env:LOCALAPPDATA\pdf-ocr" -Recurse -Force
```

## ⚠️ Notes & Limitations

* Recommended DPI is 250
* Higher DPI improves accuracy but slows processing
* OCR is CPU-intensive
* Large PDFs may take several minutes
* Do not open PDFs while processing

## 🔐 Privacy

* All OCR processing is performed locally on your machine.
* No files are uploaded
* No internet access is required after installation
* No telemetry, analytics, or tracking
