import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the connection. Controls the type of the connection object. Not mutable once the Storage Connector is created.
enum StorageConnectorConnectionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dataShare("DataShare");

  static StorageConnectorConnectionType fromValue(String value) =>
      switch (value) {
        "DataShare" => .dataShare,
        _ => throw ArgumentError(
          'Unknown StorageConnectorConnectionType value: $value',
        ),
      };
}
