import 'package:pulumi/pulumi.dart' as pulumi;

enum LoadBalancerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  application("application"),
  network("network");

  static LoadBalancerType fromValue(String value) => switch (value) {
    "application" => .application,
    "network" => .network,
    _ => throw ArgumentError('Unknown LoadBalancerType value: $value'),
  };
}
