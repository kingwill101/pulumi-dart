import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether to use dynamic compression for cached content
enum DynamicCompressionEnabled(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static DynamicCompressionEnabled fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown DynamicCompressionEnabled value: $value'),
  };
}
