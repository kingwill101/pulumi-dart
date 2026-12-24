import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of backing data source for this Storage Connector.
enum StorageConnectorDataSourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azureDataShare("Azure_DataShare");

  static StorageConnectorDataSourceType fromValue(String value) =>
      switch (value) {
        "Azure_DataShare" => .azureDataShare,
        _ => throw ArgumentError(
          'Unknown StorageConnectorDataSourceType value: $value',
        ),
      };
}
