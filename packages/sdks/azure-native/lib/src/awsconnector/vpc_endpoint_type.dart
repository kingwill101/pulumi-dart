import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of endpoint. Default: Gateway
enum VpcEndpointType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  gateway("Gateway"),
  gatewayLoadBalancer("GatewayLoadBalancer"),
  interface("Interface");

  static VpcEndpointType fromValue(String value) => switch (value) {
    "Gateway" => .gateway,
    "GatewayLoadBalancer" => .gatewayLoadBalancer,
    "Interface" => .interface,
    _ => throw ArgumentError('Unknown VpcEndpointType value: $value'),
  };
}
