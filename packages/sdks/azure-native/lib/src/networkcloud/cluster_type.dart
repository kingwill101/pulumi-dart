import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of rack configuration for the cluster.
enum ClusterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSingleRack("SingleRack"),
  valueMultiRack("MultiRack");

  static ClusterType fromValue(String value) => switch (value) {
    "SingleRack" => .valueSingleRack,
    "MultiRack" => .valueMultiRack,
    _ => throw ArgumentError('Unknown ClusterType value: $value'),
  };
}
