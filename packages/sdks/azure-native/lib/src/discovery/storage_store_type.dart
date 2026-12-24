import 'package:pulumi/pulumi.dart' as pulumi;

/// The storage store kind.
enum StorageStoreType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azureStorageBlob("AzureStorageBlob"),
  azureNetAppFiles("AzureNetAppFiles");

  static StorageStoreType fromValue(String value) => switch (value) {
    "AzureStorageBlob" => .azureStorageBlob,
    "AzureNetAppFiles" => .azureNetAppFiles,
    _ => throw ArgumentError('Unknown StorageStoreType value: $value'),
  };
}
