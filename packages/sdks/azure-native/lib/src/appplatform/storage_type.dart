import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the storage.
enum StorageType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStorageAccount("StorageAccount");

  static StorageType fromValue(String value) => switch (value) {
    "StorageAccount" => .valueStorageAccount,
    _ => throw ArgumentError('Unknown StorageType value: $value'),
  };
}
