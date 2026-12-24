import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of command content.
enum ContentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInline("Inline"),
  valueFile("File"),
  valuePath("Path");

  static ContentType fromValue(String value) => switch (value) {
    "Inline" => .valueInline,
    "File" => .valueFile,
    "Path" => .valuePath,
    _ => throw ArgumentError('Unknown ContentType value: $value'),
  };
}
