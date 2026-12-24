import 'package:pulumi/pulumi.dart' as pulumi;

/// The state of the encryption scope. Possible values (case-insensitive):  Enabled, Disabled.
enum EncryptionScopeState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static EncryptionScopeState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown EncryptionScopeState value: $value'),
  };
}
