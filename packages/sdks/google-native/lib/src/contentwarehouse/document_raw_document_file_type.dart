import 'package:pulumi/pulumi.dart' as pulumi;

/// This is used when DocAI was not used to load the document and parsing/ extracting is needed for the inline_raw_document. For example, if inline_raw_document is the byte representation of a PDF file, then this should be set to: RAW_DOCUMENT_FILE_TYPE_PDF.
enum DocumentRawDocumentFileType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  rawDocumentFileTypeUnspecified("RAW_DOCUMENT_FILE_TYPE_UNSPECIFIED"),
  rawDocumentFileTypePdf("RAW_DOCUMENT_FILE_TYPE_PDF"),
  rawDocumentFileTypeDocx("RAW_DOCUMENT_FILE_TYPE_DOCX"),
  rawDocumentFileTypeXlsx("RAW_DOCUMENT_FILE_TYPE_XLSX"),
  rawDocumentFileTypePptx("RAW_DOCUMENT_FILE_TYPE_PPTX"),
  rawDocumentFileTypeText("RAW_DOCUMENT_FILE_TYPE_TEXT"),
  rawDocumentFileTypeTiff("RAW_DOCUMENT_FILE_TYPE_TIFF");

  static DocumentRawDocumentFileType fromValue(String value) => switch (value) {
    "RAW_DOCUMENT_FILE_TYPE_UNSPECIFIED" => .rawDocumentFileTypeUnspecified,
    "RAW_DOCUMENT_FILE_TYPE_PDF" => .rawDocumentFileTypePdf,
    "RAW_DOCUMENT_FILE_TYPE_DOCX" => .rawDocumentFileTypeDocx,
    "RAW_DOCUMENT_FILE_TYPE_XLSX" => .rawDocumentFileTypeXlsx,
    "RAW_DOCUMENT_FILE_TYPE_PPTX" => .rawDocumentFileTypePptx,
    "RAW_DOCUMENT_FILE_TYPE_TEXT" => .rawDocumentFileTypeText,
    "RAW_DOCUMENT_FILE_TYPE_TIFF" => .rawDocumentFileTypeTiff,
    _ => throw ArgumentError(
      'Unknown DocumentRawDocumentFileType value: $value',
    ),
  };
}
