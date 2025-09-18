# Resume Generation System

This is the HTML resume generation stack within the job-hunt repository. It converts HTML resume templates to PDF using Chrome headless mode.

## Overview

This system provides a complete resume generation solution with multiple templates and automated PDF generation capabilities.

## Files Overview

### HTML Templates

- `resume.html` - Main resume template with compact design
- `resume-traditional.html` - Traditional resume template with different styling

### Generation Scripts

- `generate-resume.sh` - Comprehensive script that can generate both versions

### Generated Output

- `resume.pdf` - PDF generated from main template
- `resume-traditional.pdf` - PDF generated from traditional template

## Usage

**Note: All commands must be run from within this directory.**

### Generate Both Resume Versions

```bash
./generate-resume.sh
```

### Generate Specific Version

```bash
# Generate only the main resume
./generate-resume.sh resume

# Generate only the traditional resume
./generate-resume.sh traditional
```

### Manual Generation

If you need to generate PDFs manually without using the script, you can use Chrome headless directly:

```bash
# Generate main resume PDF
google-chrome --headless --disable-gpu \
  --print-to-pdf="resume.pdf" --print-to-pdf-no-header --no-pdf-header-footer \
  "file://$(pwd)/resume.html"

# Generate traditional resume PDF
google-chrome --headless --disable-gpu \
  --print-to-pdf="resume-traditional.pdf" --print-to-pdf-no-header --no-pdf-header-footer \
  "file://$(pwd)/resume-traditional.html"
```

## Requirements

- Google Chrome (installed in `/Applications/Google Chrome.app/`)
- macOS (scripts are configured for macOS paths)

## Technical Details

The scripts use Chrome's headless mode to convert HTML files to PDF:

- Removes headers and footers for clean PDF output
- Uses letter size page format
- Optimized for print with exact styling

## File History

These files were migrated from:
`/Users/dislexicmofo/Library/Mobile Documents/iCloud~md~obsidian/Documents/Test/2025 Job Hunt 2`

The scripts have been updated to work with the new repository location.
