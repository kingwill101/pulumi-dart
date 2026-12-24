import 'package:pulumi/pulumi.dart' as pulumi;

/// The storage account type used to store backups for this sql pool.
enum StorageAccountType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGRS("GRS"),
  valueLRS("LRS");

  static StorageAccountType fromValue(String value) => switch (value) {
    "GRS" => .valueGRS,
    "LRS" => .valueLRS,
    _ => throw ArgumentError('Unknown StorageAccountType value: $value'),
  };
}
