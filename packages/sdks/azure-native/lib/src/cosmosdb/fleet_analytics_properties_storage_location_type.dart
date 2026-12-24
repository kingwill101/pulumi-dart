import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the fleet analytics resource.
enum FleetAnalyticsPropertiesStorageLocationType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  storageAccount("StorageAccount"),
  fabricLakehouse("FabricLakehouse");

  static FleetAnalyticsPropertiesStorageLocationType fromValue(String value) =>
      switch (value) {
        "StorageAccount" => .storageAccount,
        "FabricLakehouse" => .fabricLakehouse,
        _ => throw ArgumentError(
          'Unknown FleetAnalyticsPropertiesStorageLocationType value: $value',
        ),
      };
}
