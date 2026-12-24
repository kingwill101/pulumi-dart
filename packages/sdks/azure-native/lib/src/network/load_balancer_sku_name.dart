import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of a load balancer SKU.
enum LoadBalancerSkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBasic("Basic"),
  valueStandard("Standard"),
  valueGateway("Gateway");

  static LoadBalancerSkuName fromValue(String value) => switch (value) {
    "Basic" => .valueBasic,
    "Standard" => .valueStandard,
    "Gateway" => .valueGateway,
    _ => throw ArgumentError('Unknown LoadBalancerSkuName value: $value'),
  };
}
