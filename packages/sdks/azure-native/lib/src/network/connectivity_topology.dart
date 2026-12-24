import 'package:pulumi/pulumi.dart' as pulumi;

/// Connectivity topology type.
enum ConnectivityTopology(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHubAndSpoke("HubAndSpoke"),
  valueMesh("Mesh");

  static ConnectivityTopology fromValue(String value) => switch (value) {
    "HubAndSpoke" => .valueHubAndSpoke,
    "Mesh" => .valueMesh,
    _ => throw ArgumentError('Unknown ConnectivityTopology value: $value'),
  };
}
