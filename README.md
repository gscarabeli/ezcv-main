# ezcv

A clean, professional CV template to create your resume.

## Preview

Check out [example.pdf](example.pdf) to see what your CV will look like.

## Quick Setup (Windows)

**Want to create your CV? Follow these simple steps:**

1. **Download this template**

   - Click the green "Code" button → "Download ZIP"
   - Extract the ZIP file to your computer

2. **Open in VS Code**

   - Install [VS Code](https://code.visualstudio.com/) if you don't have it
   - Open the extracted folder in VS Code
   - When prompted, install the "LaTeX Workshop" extension

3. **Get the compiler ready**

   - Open the terminal
   - Copy and paste this command:
     ```
     powershell -ExecutionPolicy Bypass -File .\install-tectonic.ps1
     ```
   - Press Enter and wait for "Tectonic installed successfully!"

4. **Start editing!**
   - Open `config.tex`
   - Fill in your info (name, links) and add entries with `\AddEducation{...}`, `\AddExperience{...}`, `\AddProject{...}`
   - **Save the file** (`Ctrl+S`)
   - Watch your PDF update automatically! 🎉

## Build from the command line

If you prefer a manual build instead of the editor auto-build:

### Windows (PowerShell)

1. Install Tectonic (first time only):
   ```
   powershell -ExecutionPolicy Bypass -File .\install-tectonic.ps1
   ```
2. Compile the PDF:
   ```
   tectonic resume.tex
   ```
3. Open `resume.pdf` in the project folder.

### Linux (Debian/Ubuntu)

1. Install Tectonic:
   ```bash
   sudo apt update && sudo apt install tectonic
   ```
2. Compile the PDF:
   ```bash
   tectonic resume.tex
   ```
3. Open `resume.pdf`.

## How to Customize Your CV

Edit these files with your information:

- **`config.tex`** - Your identity, links, and all content entries (Education, Experience, Projects)
- **`resume.tex`** - Advanced users only (layout/style). Not required for typical edits.
- **`sections/*.tex`** - Section headers/layout only. You usually do not need to edit these.

**Every time you save**, the PDF updates automatically in VS Code!

## Linux Setup

**For Ubuntu/Debian users:**

1. Install VS Code and open this folder
2. Install the LaTeX Workshop extension
3. Open terminal in VS Code and run:
   ```bash
   sudo apt update && sudo apt install tectonic
   ```
4. Start editing - everything works the same as Windows!

## Troubleshooting

**PDF not updating when you save?**

- Make sure the LaTeX Workshop extension is installed
- Check the bottom status bar for build progress
- Look for error messages in VS Code's "Problems" panel

**Getting "tectonic not found" error?**

- Re-run the install script: `powershell -ExecutionPolicy Bypass -File .\install-tectonic.ps1`
- Make sure you're in the correct folder when running the script

**Still having issues?**

- Try restarting VS Code
- Check VS Code's "Output" panel and select "LaTeX Workshop" from the dropdown
