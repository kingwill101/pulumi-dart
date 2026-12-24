import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of storage.
enum AzureStorageType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzureFiles("AzureFiles"),
  valueAzureBlob("AzureBlob");

  static AzureStorageType fromValue(String value) => switch (value) {
    "AzureFiles" => .valueAzureFiles,
    "AzureBlob" => .valueAzureBlob,
    _ => throw ArgumentError('Unknown AzureStorageType value: $value'),
  };
}
