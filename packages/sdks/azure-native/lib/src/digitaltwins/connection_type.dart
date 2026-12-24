import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of time series connection resource.
enum ConnectionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzureDataExplorer("AzureDataExplorer");

  static ConnectionType fromValue(String value) => switch (value) {
    "AzureDataExplorer" => .valueAzureDataExplorer,
    _ => throw ArgumentError('Unknown ConnectionType value: $value'),
  };
}
