import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the load balancer type.
enum LoadBalancerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePrivate("Private"),
  valuePublic("Public");

  static LoadBalancerType fromValue(String value) => switch (value) {
    "Private" => .valuePrivate,
    "Public" => .valuePublic,
    _ => throw ArgumentError('Unknown LoadBalancerType value: $value'),
  };
}
