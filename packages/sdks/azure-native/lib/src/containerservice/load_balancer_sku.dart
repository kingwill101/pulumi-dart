import 'package:pulumi/pulumi.dart' as pulumi;

/// The load balancer sku for the managed cluster. The default is 'standard'. See [Azure Load Balancer SKUs](https://docs.microsoft.com/azure/load-balancer/skus) for more information about the differences between load balancer SKUs.
enum LoadBalancerSku(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("standard"),
  valueBasic("basic");

  static LoadBalancerSku fromValue(String value) => switch (value) {
    "standard" => .valueStandard,
    "basic" => .valueBasic,
    _ => throw ArgumentError('Unknown LoadBalancerSku value: $value'),
  };
}
