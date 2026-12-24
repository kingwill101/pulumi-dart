import 'package:pulumi/pulumi.dart' as pulumi;

/// type of datastore; Operational/Vault/Archive
enum DataStoreTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOperationalStore("OperationalStore"),
  valueVaultStore("VaultStore"),
  valueArchiveStore("ArchiveStore");

  static DataStoreTypes fromValue(String value) => switch (value) {
    "OperationalStore" => .valueOperationalStore,
    "VaultStore" => .valueVaultStore,
    "ArchiveStore" => .valueArchiveStore,
    _ => throw ArgumentError('Unknown DataStoreTypes value: $value'),
  };
}
