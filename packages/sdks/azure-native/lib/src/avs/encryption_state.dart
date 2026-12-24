import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of customer managed encryption key
enum EncryptionState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static EncryptionState fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown EncryptionState value: $value'),
  };
}
