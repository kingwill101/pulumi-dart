import 'package:pulumi/pulumi.dart' as pulumi;

/// The key type, AzureKeyVault for enable cmk, SystemManaged for disable cmk.
enum DataEncryptionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzureKeyVault("AzureKeyVault"),
  valueSystemManaged("SystemManaged");

  static DataEncryptionType fromValue(String value) => switch (value) {
    "AzureKeyVault" => .valueAzureKeyVault,
    "SystemManaged" => .valueSystemManaged,
    _ => throw ArgumentError('Unknown DataEncryptionType value: $value'),
  };
}
