import 'package:pulumi/pulumi.dart' as pulumi;

enum FrontEndServiceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNodePort("NodePort"),
  valueLoadBalancer("LoadBalancer");

  static FrontEndServiceType fromValue(String value) => switch (value) {
    "NodePort" => .valueNodePort,
    "LoadBalancer" => .valueLoadBalancer,
    _ => throw ArgumentError('Unknown FrontEndServiceType value: $value'),
  };
}
