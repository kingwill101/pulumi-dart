import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the storage provider type on the target.
/// Applicable when StorageProjectionType is not ContainerFileSystem.
enum TargetHydrationStorageProviderType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzureFileShare("AzureFileShare");

  static TargetHydrationStorageProviderType fromValue(String value) =>
      switch (value) {
        "AzureFileShare" => .valueAzureFileShare,
        _ => throw ArgumentError(
          'Unknown TargetHydrationStorageProviderType value: $value',
        ),
      };
}
