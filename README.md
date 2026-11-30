# x2md

Convert documents and ebooks to Markdown from Python. These bindings use the
[x2md Rust crate](https://github.com/deyna256/x2md) for PDF, DjVu, EPUB, DOCX,
ODT, HTML, CSV, TSV, Markdown and plain text.

## Quick start

From this checkout, install the package with `uv pip install .`. Building from
source requires Rust. The Python API supports CPython 3.10 and newer.

```python
from io import BytesIO
from x2md import FileFormat, Ocr, convert, convert_to, iter_markdown

doc = convert(b"<h1>Hello</h1>", FileFormat.Html)
assert doc.markdown.strip() == "# Hello"
assert doc.report.source_format == FileFormat.Html

output = BytesIO()
report = convert_to(b"Name,Count\nTea,2", FileFormat.Csv, Ocr(), output)
for chunk in iter_markdown(b"plain text", FileFormat.Txt):
    print(chunk.markdown, end="")
```

The caller chooses the input format and owns the output. Use `convert_to` or
`iter_markdown` to consume output incrementally. For runtime dependencies and OCR
language data, see the [PDF](https://github.com/deyna256/x2md#pdf) and
[DjVu](https://github.com/deyna256/x2md#djvu) guides.

## Documentation

- [Python API](https://github.com/deyna256/x2md-py/blob/main/docs/python.md)
- [Architecture](https://github.com/deyna256/x2md-py/blob/main/ARCHITECTURE.md)
- [Contributing and releases](https://github.com/deyna256/x2md-py/blob/main/CONTRIBUTING.md)
- [Changelog](https://github.com/deyna256/x2md-py/blob/main/CHANGELOG.md)
- [Security policy](https://github.com/deyna256/x2md-py/blob/main/SECURITY.md)
- [MIT license](https://github.com/deyna256/x2md-py/blob/main/LICENSE)
