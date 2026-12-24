import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the type of secret store
enum SecretStoreType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalid("Invalid"),
  valueAzureKeyVault("AzureKeyVault");

  static SecretStoreType fromValue(String value) => switch (value) {
    "Invalid" => .valueInvalid,
    "AzureKeyVault" => .valueAzureKeyVault,
    _ => throw ArgumentError('Unknown SecretStoreType value: $value'),
  };
}
