import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the authentication properties. Controls the type of the authProperties object
enum StorageConnectorAuthType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  managedIdentity("ManagedIdentity");

  static StorageConnectorAuthType fromValue(String value) => switch (value) {
    "ManagedIdentity" => .managedIdentity,
    _ => throw ArgumentError('Unknown StorageConnectorAuthType value: $value'),
  };
}
