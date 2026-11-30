# Python API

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

## Functions

| Function | Result |
| --- | --- |
| `convert(source, format, ocr)` | A `MarkdownDocument` containing `markdown` and a `ConversionReport` |
| `iter_markdown(source, format, ocr)` | An iterator of `MarkdownChunk` objects in source order |
| `convert_to(source, format, ocr, output)` | Writes UTF-8 bytes to a binary writer and returns a report |
| `convert_many(inputs, ocr)` | Lazily converts pairs of source and format, stopping at the first error |
| `convert_docx_to_with_images(source, ocr, output, save_image)` | Writes DOCX Markdown and exports embedded PNGs through the callback |
| `convert_odt_to_with_images(source, ocr, output, save_image)` | Writes ODT Markdown with the same callback contract |

A source can be a path string, a path-like object, document bytes, or a binary
reader supporting `read(size)`. Explicit constructors are `Source.Path(path)`,
`Source.Bytes(data)` and `Source.Reader(reader)`. Readers start at their current
position. The caller flushes the output. An error can leave partial output.

`Ocr()` defaults to `OcrMode.Auto` and the handler's default languages.
For example, `Ocr(OcrMode.Force, [Language.Russian, Language.English])` requests
PDF or DjVu recognition in Russian and English. See the
[PDF](https://github.com/deyna256/x2md#pdf) and
[DjVu](https://github.com/deyna256/x2md#djvu) runtime requirements.

A chunk includes `markdown`, `page`, `backends` and `warnings`. A report includes
`source_format`, `backends` and `warnings`. Each `ConversionWarning` has a code,
message and optional one-based page number. A failed conversion raises
`ConversionError`; its `kind` names the Rust variant, such as `InvalidDocument`
or `BackendUnavailable`.

The image callback receives a suggested name and a binary reader with
`read(size=-1)`. Read all PNG bytes during the callback and return a safe path
relative to the Markdown. The reader expires when the callback returns.
