import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication mode which the Batch service will use to manage the auto-storage account.
enum AutoStorageAuthenticationMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  storageKeys("StorageKeys"),
  batchAccountManagedIdentity("BatchAccountManagedIdentity");

  static AutoStorageAuthenticationMode fromValue(String value) =>
      switch (value) {
        "StorageKeys" => .storageKeys,
        "BatchAccountManagedIdentity" => .batchAccountManagedIdentity,
        _ => throw ArgumentError(
          'Unknown AutoStorageAuthenticationMode value: $value',
        ),
      };
}
