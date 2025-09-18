#!/bin/bash

# Resume generation script for job-hunt repository
# Usage: ./generate-resume.sh [resume|traditional|both]

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CHROME_PATH="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"

generate_pdf() {
    local html_file="$1"
    local pdf_file="$2"
    
    echo "Generating $pdf_file from $html_file..."
    "$CHROME_PATH" --headless --disable-gpu \
        --print-to-pdf="$pdf_file" \
        --print-to-pdf-no-header \
        --no-pdf-header-footer \
        "file://$SCRIPT_DIR/$html_file"
    
    if [ $? -eq 0 ]; then
        echo "✓ Successfully generated $pdf_file"
        ls -la "$pdf_file" | awk '{print "  Size: " $5 " bytes"}'
    else
        echo "✗ Failed to generate $pdf_file"
        return 1
    fi
}

case "${1:-both}" in
    "merged"|"resume")
        generate_pdf "resume.html" "resume.pdf"
        ;;
    "alternative"|"traditional")
        generate_pdf "resume-traditional.html" "resume-traditional.pdf"
        ;;
    "both"|*)
        echo "Generating both resume versions..."
        generate_pdf "resume.html" "resume.pdf"
        generate_pdf "resume-traditional.html" "resume-traditional.pdf"
        ;;
esac

echo "Resume generation complete!"