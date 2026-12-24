import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the cluster. If set to Production, some operations might not be permitted on cluster.
enum ClusterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  production("Production"),
  nonProduction("NonProduction");

  static ClusterType fromValue(String value) => switch (value) {
    "Production" => .production,
    "NonProduction" => .nonProduction,
    _ => throw ArgumentError('Unknown ClusterType value: $value'),
  };
}
