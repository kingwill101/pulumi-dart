import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The type of hosting used by the AppGateway.
enum AppGatewayHostType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  hostTypeUnspecified("HOST_TYPE_UNSPECIFIED"),
  gcpRegionalMig("GCP_REGIONAL_MIG");

  static AppGatewayHostType fromValue(String value) => switch (value) {
    "HOST_TYPE_UNSPECIFIED" => .hostTypeUnspecified,
    "GCP_REGIONAL_MIG" => .gcpRegionalMig,
    _ => throw ArgumentError('Unknown AppGatewayHostType value: $value'),
  };
}
