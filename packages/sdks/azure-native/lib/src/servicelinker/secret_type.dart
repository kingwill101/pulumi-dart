import 'package:pulumi/pulumi.dart' as pulumi;

/// The secret type.
enum SecretType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRawValue("rawValue"),
  valueKeyVaultSecretUri("keyVaultSecretUri"),
  valueKeyVaultSecretReference("keyVaultSecretReference");

  static SecretType fromValue(String value) => switch (value) {
    "rawValue" => .valueRawValue,
    "keyVaultSecretUri" => .valueKeyVaultSecretUri,
    "keyVaultSecretReference" => .valueKeyVaultSecretReference,
    _ => throw ArgumentError('Unknown SecretType value: $value'),
  };
}
