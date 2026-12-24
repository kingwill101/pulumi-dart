import 'package:pulumi/pulumi.dart' as pulumi;

enum GooglePrivacyDlpV2DeidentifyFileTypesToTransformItem(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  fileTypeUnspecified("FILE_TYPE_UNSPECIFIED"),
  binaryFile("BINARY_FILE"),
  textFile("TEXT_FILE"),
  image("IMAGE"),
  word("WORD"),
  pdf("PDF"),
  avro("AVRO"),
  csv("CSV"),
  tsv("TSV"),
  powerpoint("POWERPOINT"),
  excel("EXCEL");

  static GooglePrivacyDlpV2DeidentifyFileTypesToTransformItem fromValue(
    String value,
  ) => switch (value) {
    "FILE_TYPE_UNSPECIFIED" => .fileTypeUnspecified,
    "BINARY_FILE" => .binaryFile,
    "TEXT_FILE" => .textFile,
    "IMAGE" => .image,
    "WORD" => .word,
    "PDF" => .pdf,
    "AVRO" => .avro,
    "CSV" => .csv,
    "TSV" => .tsv,
    "POWERPOINT" => .powerpoint,
    "EXCEL" => .excel,
    _ => throw ArgumentError(
      'Unknown GooglePrivacyDlpV2DeidentifyFileTypesToTransformItem value: $value',
    ),
  };
}
