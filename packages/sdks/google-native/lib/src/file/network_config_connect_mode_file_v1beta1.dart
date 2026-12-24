import 'package:pulumi/pulumi.dart' as pulumi;

/// The network connect mode of the Filestore instance. If not provided, the connect mode defaults to DIRECT_PEERING.
enum NetworkConfigConnectModeFileV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  connectModeUnspecified("CONNECT_MODE_UNSPECIFIED"),
  directPeering("DIRECT_PEERING"),
  privateServiceAccess("PRIVATE_SERVICE_ACCESS");

  static NetworkConfigConnectModeFileV1beta1 fromValue(String value) =>
      switch (value) {
        "CONNECT_MODE_UNSPECIFIED" => .connectModeUnspecified,
        "DIRECT_PEERING" => .directPeering,
        "PRIVATE_SERVICE_ACCESS" => .privateServiceAccess,
        _ => throw ArgumentError(
          'Unknown NetworkConfigConnectModeFileV1beta1 value: $value',
        ),
      };
}
