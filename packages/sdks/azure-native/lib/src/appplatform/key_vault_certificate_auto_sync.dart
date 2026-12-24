import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether to automatically synchronize certificate from key vault or not.
enum KeyVaultCertificateAutoSync(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static KeyVaultCertificateAutoSync fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError(
      'Unknown KeyVaultCertificateAutoSync value: $value',
    ),
  };
}
