import 'package:pulumi/pulumi.dart' as pulumi;

/// Cluster subnet type.
enum ClusterSubnetType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  singleSubnet("SingleSubnet"),
  multiSubnet("MultiSubnet");

  static ClusterSubnetType fromValue(String value) => switch (value) {
    "SingleSubnet" => .singleSubnet,
    "MultiSubnet" => .multiSubnet,
    _ => throw ArgumentError('Unknown ClusterSubnetType value: $value'),
  };
}
