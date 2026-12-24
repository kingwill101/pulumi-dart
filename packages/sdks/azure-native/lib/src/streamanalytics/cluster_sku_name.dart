import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the SKU name of the cluster. Required on PUT (CreateOrUpdate) requests.
enum ClusterSkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDefault("Default");

  static ClusterSkuName fromValue(String value) => switch (value) {
    "Default" => .valueDefault,
    _ => throw ArgumentError('Unknown ClusterSkuName value: $value'),
  };
}
