import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether master virtual machines are encrypted at host.
enum EncryptionAtHost(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static EncryptionAtHost fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError('Unknown EncryptionAtHost value: $value'),
  };
}
