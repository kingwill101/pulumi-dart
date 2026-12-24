import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the load balancer.
enum LoadBalancerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBreadthFirst("BreadthFirst"),
  valueDepthFirst("DepthFirst"),
  valuePersistent("Persistent");

  static LoadBalancerType fromValue(String value) => switch (value) {
    "BreadthFirst" => .valueBreadthFirst,
    "DepthFirst" => .valueDepthFirst,
    "Persistent" => .valuePersistent,
    _ => throw ArgumentError('Unknown LoadBalancerType value: $value'),
  };
}
