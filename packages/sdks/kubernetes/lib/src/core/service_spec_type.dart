import 'package:pulumi/pulumi.dart' as pulumi;

enum ServiceSpecType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueExternalName("ExternalName"),
  valueClusterIP("ClusterIP"),
  valueNodePort("NodePort"),
  valueLoadBalancer("LoadBalancer");

  static ServiceSpecType fromValue(String value) => switch (value) {
    "ExternalName" => .valueExternalName,
    "ClusterIP" => .valueClusterIP,
    "NodePort" => .valueNodePort,
    "LoadBalancer" => .valueLoadBalancer,
    _ => throw ArgumentError('Unknown ServiceSpecType value: $value'),
  };
}
