import 'package:pulumi/pulumi.dart' as pulumi;

/// The encryptionScope state.
enum EncryptionScopeState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static EncryptionScopeState fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError('Unknown EncryptionScopeState value: $value'),
  };
}
