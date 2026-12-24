import 'package:pulumi/pulumi.dart' as pulumi;

/// Source of key used to encrypt data in volume. Applicable if NetApp account has encryption.keySource = 'Microsoft.KeyVault'. Possible values (case-insensitive) are: 'Microsoft.NetApp, Microsoft.KeyVault'
enum EncryptionKeySource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMicrosoftNetApp("Microsoft.NetApp"),
  valueMicrosoftKeyVault("Microsoft.KeyVault");

  static EncryptionKeySource fromValue(String value) => switch (value) {
    "Microsoft.NetApp" => .valueMicrosoftNetApp,
    "Microsoft.KeyVault" => .valueMicrosoftKeyVault,
    _ => throw ArgumentError('Unknown EncryptionKeySource value: $value'),
  };
}
