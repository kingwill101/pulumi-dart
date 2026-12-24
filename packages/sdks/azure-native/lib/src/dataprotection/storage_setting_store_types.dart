import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the type of the datastore.
enum StorageSettingStoreTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueArchiveStore("ArchiveStore"),
  valueOperationalStore("OperationalStore"),
  valueVaultStore("VaultStore");

  static StorageSettingStoreTypes fromValue(String value) => switch (value) {
    "ArchiveStore" => .valueArchiveStore,
    "OperationalStore" => .valueOperationalStore,
    "VaultStore" => .valueVaultStore,
    _ => throw ArgumentError('Unknown StorageSettingStoreTypes value: $value'),
  };
}
