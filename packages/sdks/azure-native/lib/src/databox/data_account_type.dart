import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the account of data.
enum DataAccountType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStorageAccount("StorageAccount"),
  valueManagedDisk("ManagedDisk");

  static DataAccountType fromValue(String value) => switch (value) {
    "StorageAccount" => .valueStorageAccount,
    "ManagedDisk" => .valueManagedDisk,
    _ => throw ArgumentError('Unknown DataAccountType value: $value'),
  };
}
