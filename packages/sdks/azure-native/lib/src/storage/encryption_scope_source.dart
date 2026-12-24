import 'package:pulumi/pulumi.dart' as pulumi;

/// The provider for the encryption scope. Possible values (case-insensitive):  Microsoft.Storage, Microsoft.KeyVault.
enum EncryptionScopeSource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMicrosoftStorage("Microsoft.Storage"),
  valueMicrosoftKeyVault("Microsoft.KeyVault");

  static EncryptionScopeSource fromValue(String value) => switch (value) {
    "Microsoft.Storage" => .valueMicrosoftStorage,
    "Microsoft.KeyVault" => .valueMicrosoftKeyVault,
    _ => throw ArgumentError('Unknown EncryptionScopeSource value: $value'),
  };
}
