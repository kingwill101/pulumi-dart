import 'package:pulumi/pulumi.dart' as pulumi;

/// The azure resource type.
enum AzureResourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueKeyVault("KeyVault");

  static AzureResourceType fromValue(String value) => switch (value) {
    "KeyVault" => .valueKeyVault,
    _ => throw ArgumentError('Unknown AzureResourceType value: $value'),
  };
}
