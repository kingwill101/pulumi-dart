import 'package:pulumi/pulumi.dart' as pulumi;

/// Kubernetes Service type of this listener.
enum ServiceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  clusterIp("ClusterIp"),
  loadBalancer("LoadBalancer"),
  nodePort("NodePort");

  static ServiceType fromValue(String value) => switch (value) {
    "ClusterIp" => .clusterIp,
    "LoadBalancer" => .loadBalancer,
    "NodePort" => .nodePort,
    _ => throw ArgumentError('Unknown ServiceType value: $value'),
  };
}
