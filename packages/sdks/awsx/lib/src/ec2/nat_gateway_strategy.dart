import 'package:pulumi/pulumi.dart' as pulumi;

/// A strategy for creating NAT Gateways for private subnets within a VPC.
enum NatGatewayStrategy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueSingle("Single"),
  valueOnePerAz("OnePerAz");

  static NatGatewayStrategy fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Single" => .valueSingle,
    "OnePerAz" => .valueOnePerAz,
    _ => throw ArgumentError('Unknown NatGatewayStrategy value: $value'),
  };
}
