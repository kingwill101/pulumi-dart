import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Indicates the user requested specifc connection type between Tenant and Customer projects. You cannot set networking connection type in public IP environment.
enum NetworkingConfigConnectionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  connectionTypeUnspecified("CONNECTION_TYPE_UNSPECIFIED"),
  vpcPeering("VPC_PEERING"),
  privateServiceConnect("PRIVATE_SERVICE_CONNECT");

  static NetworkingConfigConnectionType fromValue(String value) =>
      switch (value) {
        "CONNECTION_TYPE_UNSPECIFIED" => .connectionTypeUnspecified,
        "VPC_PEERING" => .vpcPeering,
        "PRIVATE_SERVICE_CONNECT" => .privateServiceConnect,
        _ => throw ArgumentError(
          'Unknown NetworkingConfigConnectionType value: $value',
        ),
      };
}
