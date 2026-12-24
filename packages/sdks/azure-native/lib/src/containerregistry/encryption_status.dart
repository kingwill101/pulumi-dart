import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether or not the encryption is enabled for container registry.
enum EncryptionStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("enabled"),
  valueDisabled("disabled");

  static EncryptionStatus fromValue(String value) => switch (value) {
    "enabled" => .valueEnabled,
    "disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown EncryptionStatus value: $value'),
  };
}
