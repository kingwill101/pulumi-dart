import 'package:pulumi/pulumi.dart' as pulumi;

/// The intended operation for a cluster.
enum OperationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  clusterProvisioning("ClusterProvisioning"),
  clusterUpgrade("ClusterUpgrade");

  static OperationType fromValue(String value) => switch (value) {
    "ClusterProvisioning" => .clusterProvisioning,
    "ClusterUpgrade" => .clusterUpgrade,
    _ => throw ArgumentError('Unknown OperationType value: $value'),
  };
}
