import 'package:pulumi/pulumi.dart' as pulumi;

/// The sku name.
enum SnapshotStorageAccountTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standardLRS("Standard_LRS"),
  premiumLRS("Premium_LRS"),
  standardZRS("Standard_ZRS");

  static SnapshotStorageAccountTypes fromValue(String value) => switch (value) {
    "Standard_LRS" => .standardLRS,
    "Premium_LRS" => .premiumLRS,
    "Standard_ZRS" => .standardZRS,
    _ => throw ArgumentError(
      'Unknown SnapshotStorageAccountTypes value: $value',
    ),
  };
}
