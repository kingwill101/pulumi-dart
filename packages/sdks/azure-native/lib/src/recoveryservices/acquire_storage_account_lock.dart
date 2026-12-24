import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether storage account lock is to be acquired for this container or not.
enum AcquireStorageAccountLock(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAcquire("Acquire"),
  valueNotAcquire("NotAcquire");

  static AcquireStorageAccountLock fromValue(String value) => switch (value) {
    "Acquire" => .valueAcquire,
    "NotAcquire" => .valueNotAcquire,
    _ => throw ArgumentError('Unknown AcquireStorageAccountLock value: $value'),
  };
}
