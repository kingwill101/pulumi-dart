import 'package:pulumi/pulumi.dart' as pulumi;

enum SecretStoreType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueKubeSecret("KubeSecret"),
  valueKeyVaultSecret("KeyVaultSecret"),
  valueAppServiceAppSettings("AppServiceAppSettings");

  static SecretStoreType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "KubeSecret" => .valueKubeSecret,
    "KeyVaultSecret" => .valueKeyVaultSecret,
    "AppServiceAppSettings" => .valueAppServiceAppSettings,
    _ => throw ArgumentError('Unknown SecretStoreType value: $value'),
  };
}
