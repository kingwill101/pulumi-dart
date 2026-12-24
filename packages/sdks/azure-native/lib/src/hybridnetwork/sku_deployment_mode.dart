import 'package:pulumi/pulumi.dart' as pulumi;

/// The sku deployment mode.
enum SkuDeploymentMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueAzure("Azure"),
  valuePrivateEdgeZone("PrivateEdgeZone");

  static SkuDeploymentMode fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "Azure" => .valueAzure,
    "PrivateEdgeZone" => .valuePrivateEdgeZone,
    _ => throw ArgumentError('Unknown SkuDeploymentMode value: $value'),
  };
}
