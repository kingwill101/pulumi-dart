import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Indicates the type of storage account.
enum Kind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStorage("Storage"),
  valueStorageV2("StorageV2"),
  valueBlobStorage("BlobStorage"),
  valueFileStorage("FileStorage"),
  valueBlockBlobStorage("BlockBlobStorage");

  static Kind fromValue(String value) => switch (value) {
    "Storage" => .valueStorage,
    "StorageV2" => .valueStorageV2,
    "BlobStorage" => .valueBlobStorage,
    "FileStorage" => .valueFileStorage,
    "BlockBlobStorage" => .valueBlockBlobStorage,
    _ => throw ArgumentError('Unknown Kind value: $value'),
  };
}
