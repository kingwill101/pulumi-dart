import 'package:pulumi/pulumi.dart' as pulumi;

/// The location where this mapping applies.
enum InputMappingLocation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("UNKNOWN"),
  path("PATH"),
  query("QUERY"),
  body("BODY"),
  header("HEADER");

  static InputMappingLocation fromValue(String value) => switch (value) {
    "UNKNOWN" => .unknown,
    "PATH" => .path,
    "QUERY" => .query,
    "BODY" => .body,
    "HEADER" => .header,
    _ => throw ArgumentError('Unknown InputMappingLocation value: $value'),
  };
}
