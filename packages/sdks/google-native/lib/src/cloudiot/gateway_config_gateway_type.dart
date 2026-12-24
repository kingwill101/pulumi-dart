import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether the device is a gateway.
enum GatewayConfigGatewayType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  gatewayTypeUnspecified("GATEWAY_TYPE_UNSPECIFIED"),
  gateway("GATEWAY"),
  nonGateway("NON_GATEWAY");

  static GatewayConfigGatewayType fromValue(String value) => switch (value) {
    "GATEWAY_TYPE_UNSPECIFIED" => .gatewayTypeUnspecified,
    "GATEWAY" => .gateway,
    "NON_GATEWAY" => .nonGateway,
    _ => throw ArgumentError('Unknown GatewayConfigGatewayType value: $value'),
  };
}
