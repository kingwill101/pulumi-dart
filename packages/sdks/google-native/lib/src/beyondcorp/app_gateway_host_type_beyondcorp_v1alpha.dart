import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The type of hosting used by the AppGateway.
enum AppGatewayHostTypeBeyondcorpV1alpha(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  hostTypeUnspecified("HOST_TYPE_UNSPECIFIED"),
  gcpRegionalMig("GCP_REGIONAL_MIG");

  static AppGatewayHostTypeBeyondcorpV1alpha fromValue(String value) =>
      switch (value) {
        "HOST_TYPE_UNSPECIFIED" => .hostTypeUnspecified,
        "GCP_REGIONAL_MIG" => .gcpRegionalMig,
        _ => throw ArgumentError(
          'Unknown AppGatewayHostTypeBeyondcorpV1alpha value: $value',
        ),
      };
}
