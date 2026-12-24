import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Indicates the user requested specifc connection type between Tenant and Customer projects. You cannot set networking connection type in public IP environment.
enum NetworkingConfigConnectionTypeComposerV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  connectionTypeUnspecified("CONNECTION_TYPE_UNSPECIFIED"),
  vpcPeering("VPC_PEERING"),
  privateServiceConnect("PRIVATE_SERVICE_CONNECT");

  static NetworkingConfigConnectionTypeComposerV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "CONNECTION_TYPE_UNSPECIFIED" => .connectionTypeUnspecified,
    "VPC_PEERING" => .vpcPeering,
    "PRIVATE_SERVICE_CONNECT" => .privateServiceConnect,
    _ => throw ArgumentError(
      'Unknown NetworkingConfigConnectionTypeComposerV1beta1 value: $value',
    ),
  };
}
