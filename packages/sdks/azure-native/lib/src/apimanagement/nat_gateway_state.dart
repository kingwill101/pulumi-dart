import 'package:pulumi/pulumi.dart' as pulumi;

/// Property can be used to enable NAT Gateway for this API Management service.
enum NatGatewayState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static NatGatewayState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown NatGatewayState value: $value'),
  };
}
