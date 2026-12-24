import 'package:pulumi/pulumi.dart' as pulumi;

/// Encryption Key Source
enum EncryptionKeySourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  microsoftAutomation("Microsoft.Automation"),
  microsoftKeyvault("Microsoft.Keyvault");

  static EncryptionKeySourceType fromValue(String value) => switch (value) {
    "Microsoft.Automation" => .microsoftAutomation,
    "Microsoft.Keyvault" => .microsoftKeyvault,
    _ => throw ArgumentError('Unknown EncryptionKeySourceType value: $value'),
  };
}
