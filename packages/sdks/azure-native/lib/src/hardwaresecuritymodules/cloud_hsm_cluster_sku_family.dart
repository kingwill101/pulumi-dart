import 'package:pulumi/pulumi.dart' as pulumi;

/// Sku family of the Cloud HSM Cluster
enum CloudHsmClusterSkuFamily(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueB("B");

  static CloudHsmClusterSkuFamily fromValue(String value) => switch (value) {
    "B" => .valueB,
    _ => throw ArgumentError('Unknown CloudHsmClusterSkuFamily value: $value'),
  };
}
