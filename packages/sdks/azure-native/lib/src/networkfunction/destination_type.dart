import 'package:pulumi/pulumi.dart' as pulumi;

/// Emission destination type.
enum DestinationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azureMonitor("AzureMonitor");

  static DestinationType fromValue(String value) => switch (value) {
    "AzureMonitor" => .azureMonitor,
    _ => throw ArgumentError('Unknown DestinationType value: $value'),
  };
}
