import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Specifies the status of content safety.
enum ContentSafetyStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static ContentSafetyStatus fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown ContentSafetyStatus value: $value'),
  };
}
