import 'package:pulumi/pulumi.dart' as pulumi;

/// Cluster type
enum ClusterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aKS("AKS");

  static ClusterType fromValue(String value) => switch (value) {
    "AKS" => .aKS,
    _ => throw ArgumentError('Unknown ClusterType value: $value'),
  };
}
