import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the storage mount.
enum StorageMountType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azureFiles("AzureFiles"),
  localStorage("LocalStorage"),
  fileShare("FileShare");

  static StorageMountType fromValue(String value) => switch (value) {
    "AzureFiles" => .azureFiles,
    "LocalStorage" => .localStorage,
    "FileShare" => .fileShare,
    _ => throw ArgumentError('Unknown StorageMountType value: $value'),
  };
}
