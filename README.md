# PDF OCR Searchable (PowerShell)

Convert image-based PDFs into **searchable PDFs** using **Tesseract OCR** and **Poppler (pdftoppm)**.

This project is designed to be used with a **one-line bootstrap installer**
so users do not need to manually install dependencies.

---

## ✨ Features

- Converts all PDFs in a folder
- Produces searchable PDFs
- Hindi + English OCR
- Works on Windows
- PowerShell 5.1+
- Fully offline (no uploads)

---

## 📦 Requirements (Handled by Installer)

- Tesseract OCR
- Poppler (pdftoppm)

> End users do **not** need to install these manually when using the bootstrap installer.

---

## ▶️ Script Usage (Direct)

If dependencies are already in PATH:

```powershell
.\ocr-pdf-folder.ps1 "C:\path\to\pdfs"
