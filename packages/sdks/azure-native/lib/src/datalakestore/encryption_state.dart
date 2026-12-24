import 'package:pulumi/pulumi.dart' as pulumi;

/// The current state of encryption for this Data Lake Store account.
enum EncryptionState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static EncryptionState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown EncryptionState value: $value'),
  };
}
