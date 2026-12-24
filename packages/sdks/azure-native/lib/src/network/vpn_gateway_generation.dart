import 'package:pulumi/pulumi.dart' as pulumi;

/// The generation for this VirtualNetworkGateway. Must be None if gatewayType is not VPN.
enum VpnGatewayGeneration(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueGeneration1("Generation1"),
  valueGeneration2("Generation2");

  static VpnGatewayGeneration fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Generation1" => .valueGeneration1,
    "Generation2" => .valueGeneration2,
    _ => throw ArgumentError('Unknown VpnGatewayGeneration value: $value'),
  };
}
