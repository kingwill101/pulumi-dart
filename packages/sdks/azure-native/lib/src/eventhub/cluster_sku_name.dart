import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of this SKU.
enum ClusterSkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDedicated("Dedicated");

  static ClusterSkuName fromValue(String value) => switch (value) {
    "Dedicated" => .valueDedicated,
    _ => throw ArgumentError('Unknown ClusterSkuName value: $value'),
  };
}
