import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage Discovery Resource Type
enum StorageDiscoveryResourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  storageAccounts("Microsoft.Storage/storageAccounts");

  static StorageDiscoveryResourceType fromValue(String value) =>
      switch (value) {
        "Microsoft.Storage/storageAccounts" => .storageAccounts,
        _ => throw ArgumentError(
          'Unknown StorageDiscoveryResourceType value: $value',
        ),
      };
}
