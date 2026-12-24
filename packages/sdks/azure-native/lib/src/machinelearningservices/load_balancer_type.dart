import 'package:pulumi/pulumi.dart' as pulumi;

/// Load Balancer Type
enum LoadBalancerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  publicIp("PublicIp"),
  internalLoadBalancer("InternalLoadBalancer");

  static LoadBalancerType fromValue(String value) => switch (value) {
    "PublicIp" => .publicIp,
    "InternalLoadBalancer" => .internalLoadBalancer,
    _ => throw ArgumentError('Unknown LoadBalancerType value: $value'),
  };
}
