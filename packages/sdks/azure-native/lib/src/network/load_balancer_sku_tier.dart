import 'package:pulumi/pulumi.dart' as pulumi;

/// Tier of a load balancer SKU.
enum LoadBalancerSkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRegional("Regional"),
  valueGlobal("Global");

  static LoadBalancerSkuTier fromValue(String value) => switch (value) {
    "Regional" => .valueRegional,
    "Global" => .valueGlobal,
    _ => throw ArgumentError('Unknown LoadBalancerSkuTier value: $value'),
  };
}
