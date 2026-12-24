import 'package:pulumi/pulumi.dart' as pulumi;

/// Data source type.
enum SourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDelimitedFiles("delimited_files"),
  valueJsonLinesFiles("json_lines_files"),
  valueParquetFiles("parquet_files");

  static SourceType fromValue(String value) => switch (value) {
    "delimited_files" => .valueDelimitedFiles,
    "json_lines_files" => .valueJsonLinesFiles,
    "parquet_files" => .valueParquetFiles,
    _ => throw ArgumentError('Unknown SourceType value: $value'),
  };
}
