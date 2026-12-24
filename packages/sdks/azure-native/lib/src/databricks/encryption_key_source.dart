import 'package:pulumi/pulumi.dart' as pulumi;

/// The encryption keySource (provider). Possible values (case-insensitive):  Microsoft.Keyvault
enum EncryptionKeySource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  microsoftKeyvault("Microsoft.Keyvault");

  static EncryptionKeySource fromValue(String value) => switch (value) {
    "Microsoft.Keyvault" => .microsoftKeyvault,
    _ => throw ArgumentError('Unknown EncryptionKeySource value: $value'),
  };
}
