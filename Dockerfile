ARG OPENWEBUI_IMAGE=ghcr.io/open-webui/open-webui:main
FROM ${OPENWEBUI_IMAGE}

# Install system dependencies required by pytesseract (OCRed text in PDFs)
# and curl (for downloading official pandoc binary)
RUN apt-get update && apt-get install -y --no-install-recommends \
    tesseract-ocr \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Replace Debian's pandoc with the official static binary which has
# embed_data_files enabled (needed for --sandbox mode with docx output)
# The distro-packaged pandoc lacks this flag, causing exit code 97 when
# Open WebUI converts uploaded ODT files for RAG ingestion.
RUN PANDOC_VERSION=2.17.1.1 && \
    curl -sL "https://github.com/jgm/pandoc/releases/download/${PANDOC_VERSION}/pandoc-${PANDOC_VERSION}-linux-amd64.tar.gz" \
    | tar xz -C /tmp && \
    cp /tmp/pandoc-${PANDOC_VERSION}/bin/pandoc /usr/local/bin/pandoc && \
    rm -rf /tmp/pandoc-${PANDOC_VERSION}

# Install Python packages missing from the base image for office file editing
#   docx-revisions  — Word track changes (redlines)
#   odfpy           — LibreOffice ODF read/write (.odt, .ods, .odp)
#   PyMuPDF         — PDF merge/split/sticky notes
#   pytesseract     — OCR via tesseract binary
#   qrcode          — QR code generation
RUN pip install --no-cache-dir \
    docx-revisions \
    odfpy \
    PyMuPDF \
    pytesseract \
    qrcode