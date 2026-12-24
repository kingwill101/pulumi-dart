import 'package:pulumi/pulumi.dart' as pulumi;

/// The Kubernetes Service type to deploy for Listener.
enum ServiceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  clusterIp("clusterIp"),
  loadBalancer("loadBalancer"),
  nodePort("nodePort");

  static ServiceType fromValue(String value) => switch (value) {
    "clusterIp" => .clusterIp,
    "loadBalancer" => .loadBalancer,
    "nodePort" => .nodePort,
    _ => throw ArgumentError('Unknown ServiceType value: $value'),
  };
}
