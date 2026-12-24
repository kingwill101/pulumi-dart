import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of connected cluster.
enum ConnectedClusterKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueProvisionedCluster("ProvisionedCluster");

  static ConnectedClusterKind fromValue(String value) => switch (value) {
    "ProvisionedCluster" => .valueProvisionedCluster,
    _ => throw ArgumentError('Unknown ConnectedClusterKind value: $value'),
  };
}
