import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Type of connection for establishing private IP connectivity between the Data Fusion customer project VPC and the corresponding tenant project from a predefined list of available connection modes. If this field is unspecified for a private instance, VPC peering is used.
enum NetworkConfigConnectionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  connectionTypeUnspecified("CONNECTION_TYPE_UNSPECIFIED"),
  vpcPeering("VPC_PEERING"),
  privateServiceConnectInterfaces("PRIVATE_SERVICE_CONNECT_INTERFACES");

  static NetworkConfigConnectionType fromValue(String value) => switch (value) {
    "CONNECTION_TYPE_UNSPECIFIED" => .connectionTypeUnspecified,
    "VPC_PEERING" => .vpcPeering,
    "PRIVATE_SERVICE_CONNECT_INTERFACES" => .privateServiceConnectInterfaces,
    _ => throw ArgumentError(
      'Unknown NetworkConfigConnectionType value: $value',
    ),
  };
}
