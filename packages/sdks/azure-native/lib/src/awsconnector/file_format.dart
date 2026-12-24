import 'package:pulumi/pulumi.dart' as pulumi;

/// Property fileFormat
enum FileFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  parquet("parquet"),
  plainText("plain-text");

  static FileFormat fromValue(String value) => switch (value) {
    "parquet" => .parquet,
    "plain-text" => .plainText,
    _ => throw ArgumentError('Unknown FileFormat value: $value'),
  };
}
