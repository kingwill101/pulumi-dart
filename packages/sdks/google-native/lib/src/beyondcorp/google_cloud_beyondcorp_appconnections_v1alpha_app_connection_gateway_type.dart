import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The type of hosting used by the gateway.
enum GoogleCloudBeyondcorpAppconnectionsV1alphaAppConnectionGatewayType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  gcpRegionalMig("GCP_REGIONAL_MIG");

  static GoogleCloudBeyondcorpAppconnectionsV1alphaAppConnectionGatewayType
  fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "GCP_REGIONAL_MIG" => .gcpRegionalMig,
    _ => throw ArgumentError(
      'Unknown GoogleCloudBeyondcorpAppconnectionsV1alphaAppConnectionGatewayType value: $value',
    ),
  };
}
