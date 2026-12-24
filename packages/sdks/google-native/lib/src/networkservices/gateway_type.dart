import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The type of the customer managed gateway. This field is required. If unspecified, an error is returned.
enum GatewayType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  openMesh("OPEN_MESH"),
  secureWebGateway("SECURE_WEB_GATEWAY");

  static GatewayType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "OPEN_MESH" => .openMesh,
    "SECURE_WEB_GATEWAY" => .secureWebGateway,
    _ => throw ArgumentError('Unknown GatewayType value: $value'),
  };
}
