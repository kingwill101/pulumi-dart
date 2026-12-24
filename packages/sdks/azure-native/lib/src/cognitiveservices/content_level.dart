import 'package:pulumi/pulumi.dart' as pulumi;

/// Level at which content is filtered.
enum ContentLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  low("Low"),
  medium("Medium"),
  high("High");

  static ContentLevel fromValue(String value) => switch (value) {
    "Low" => .low,
    "Medium" => .medium,
    "High" => .high,
    _ => throw ArgumentError('Unknown ContentLevel value: $value'),
  };
}
