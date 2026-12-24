import 'package:pulumi/pulumi.dart' as pulumi;

/// Controls certain runtime behaviors of the streaming job.
enum CompatibilityLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  value10("1.0"),
  value12("1.2");

  static CompatibilityLevel fromValue(String value) => switch (value) {
    "1.0" => .value10,
    "1.2" => .value12,
    _ => throw ArgumentError('Unknown CompatibilityLevel value: $value'),
  };
}
