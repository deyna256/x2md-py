# Changelog

Release entries are assembled from fragments in `changelog.d/`.

<!-- towncrier release notes start -->

## [0.1.2] - 2026-11-30

### Added

- Recognize scanned DjVu pages with x2md 0.1.2. Auto preserves embedded text, Off stays text-only, and Force recognizes visible content. OCR requires DjVuLibre, Tesseract and the requested language data.


## [0.1.1] - 2026-11-30

### Fixed

- Reduce peak memory when converting DjVu documents from a file path by skipping image data and reading page text layers on demand.


## [0.1.0] - 2026-11-30

### Added

- Convert documents through the x2md Rust engine from Python. Read Markdown chunks, write to a binary stream, or export embedded PNG images.
