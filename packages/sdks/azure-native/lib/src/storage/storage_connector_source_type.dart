import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the Storage Connector. Not mutable once the Storage Connector is created."
enum StorageConnectorSourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dataShare("DataShare");

  static StorageConnectorSourceType fromValue(String value) => switch (value) {
    "DataShare" => .dataShare,
    _ => throw ArgumentError(
      'Unknown StorageConnectorSourceType value: $value',
    ),
  };
}
