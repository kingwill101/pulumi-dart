import 'package:pulumi/pulumi.dart' as pulumi;

/// Intended usage of the cluster
enum ClusterPurpose(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  fastProd("FastProd"),
  denseProd("DenseProd"),
  devTest("DevTest");

  static ClusterPurpose fromValue(String value) => switch (value) {
    "FastProd" => .fastProd,
    "DenseProd" => .denseProd,
    "DevTest" => .devTest,
    _ => throw ArgumentError('Unknown ClusterPurpose value: $value'),
  };
}
