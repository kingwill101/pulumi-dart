import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional: Specifies the update channel for the monthly Redis updates your Redis Cache will receive. Caches using 'Preview' update channel get latest Redis updates at least 4 weeks ahead of 'Stable' channel caches. Default value is 'Stable'.
enum UpdateChannel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stable("Stable"),
  preview("Preview");

  static UpdateChannel fromValue(String value) => switch (value) {
    "Stable" => .stable,
    "Preview" => .preview,
    _ => throw ArgumentError('Unknown UpdateChannel value: $value'),
  };
}
