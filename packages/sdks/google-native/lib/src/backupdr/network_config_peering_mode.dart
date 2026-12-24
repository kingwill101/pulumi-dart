import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The network connect mode of the ManagementServer instance. For this version, only PRIVATE_SERVICE_ACCESS is supported.
enum NetworkConfigPeeringMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  peeringModeUnspecified("PEERING_MODE_UNSPECIFIED"),
  privateServiceAccess("PRIVATE_SERVICE_ACCESS");

  static NetworkConfigPeeringMode fromValue(String value) => switch (value) {
    "PEERING_MODE_UNSPECIFIED" => .peeringModeUnspecified,
    "PRIVATE_SERVICE_ACCESS" => .privateServiceAccess,
    _ => throw ArgumentError('Unknown NetworkConfigPeeringMode value: $value'),
  };
}
