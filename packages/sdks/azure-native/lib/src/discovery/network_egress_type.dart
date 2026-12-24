import 'package:pulumi/pulumi.dart' as pulumi;

/// Network egress type provisioned for the supercomputer workloads.
/// Defaults to LoadBalancer if not specified.
/// If None is specified, the customer is responsible for providing outbound connectivity for Supercomputer functionality.
enum NetworkEgressType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  loadBalancer("LoadBalancer"),
  none("None");

  static NetworkEgressType fromValue(String value) => switch (value) {
    "LoadBalancer" => .loadBalancer,
    "None" => .none,
    _ => throw ArgumentError('Unknown NetworkEgressType value: $value'),
  };
}
