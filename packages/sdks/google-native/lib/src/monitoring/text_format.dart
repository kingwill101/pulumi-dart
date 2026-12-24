import 'package:pulumi/pulumi.dart' as pulumi;

/// How the text content is formatted.
enum TextFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  formatUnspecified("FORMAT_UNSPECIFIED"),
  markdown("MARKDOWN"),
  raw("RAW");

  static TextFormat fromValue(String value) => switch (value) {
    "FORMAT_UNSPECIFIED" => .formatUnspecified,
    "MARKDOWN" => .markdown,
    "RAW" => .raw,
    _ => throw ArgumentError('Unknown TextFormat value: $value'),
  };
}
