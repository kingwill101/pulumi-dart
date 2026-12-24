import 'package:pulumi/pulumi.dart' as pulumi;

/// The server key type like 'ServiceManaged', 'AzureKeyVault'.
enum ServerKeyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueServiceManaged("ServiceManaged"),
  valueAzureKeyVault("AzureKeyVault");

  static ServerKeyType fromValue(String value) => switch (value) {
    "ServiceManaged" => .valueServiceManaged,
    "AzureKeyVault" => .valueAzureKeyVault,
    _ => throw ArgumentError('Unknown ServerKeyType value: $value'),
  };
}
