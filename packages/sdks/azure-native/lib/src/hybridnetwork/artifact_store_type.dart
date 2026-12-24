import 'package:pulumi/pulumi.dart' as pulumi;

/// The artifact store type.
enum ArtifactStoreType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueAzureContainerRegistry("AzureContainerRegistry"),
  valueAzureStorageAccount("AzureStorageAccount");

  static ArtifactStoreType fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "AzureContainerRegistry" => .valueAzureContainerRegistry,
    "AzureStorageAccount" => .valueAzureStorageAccount,
    _ => throw ArgumentError('Unknown ArtifactStoreType value: $value'),
  };
}
