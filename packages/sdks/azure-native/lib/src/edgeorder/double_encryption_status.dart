import 'package:pulumi/pulumi.dart' as pulumi;

/// Double encryption status as entered by the customer. It is compulsory to give this parameter if the 'Deny' or 'Disabled' policy is configured.
enum DoubleEncryptionStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static DoubleEncryptionStatus fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown DoubleEncryptionStatus value: $value'),
  };
}
