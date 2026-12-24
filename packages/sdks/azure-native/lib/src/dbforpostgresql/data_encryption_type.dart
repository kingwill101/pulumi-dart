import 'package:pulumi/pulumi.dart' as pulumi;

enum DataEncryptionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azureKeyVault("AzureKeyVault"),
  systemAssigned("SystemAssigned");

  static DataEncryptionType fromValue(String value) => switch (value) {
    "AzureKeyVault" => .azureKeyVault,
    "SystemAssigned" => .systemAssigned,
    _ => throw ArgumentError('Unknown DataEncryptionType value: $value'),
  };
}
