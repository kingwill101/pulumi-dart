import 'package:pulumi/pulumi.dart' as pulumi;

/// Current status of the storage account
enum StorageAccountStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOK("OK"),
  valueOffline("Offline"),
  valueUnknown("Unknown"),
  valueUpdating("Updating"),
  valueNeedsAttention("NeedsAttention");

  static StorageAccountStatus fromValue(String value) => switch (value) {
    "OK" => .valueOK,
    "Offline" => .valueOffline,
    "Unknown" => .valueUnknown,
    "Updating" => .valueUpdating,
    "NeedsAttention" => .valueNeedsAttention,
    _ => throw ArgumentError('Unknown StorageAccountStatus value: $value'),
  };
}
