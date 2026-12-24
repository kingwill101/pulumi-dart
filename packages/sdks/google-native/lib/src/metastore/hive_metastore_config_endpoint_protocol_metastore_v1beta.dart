import 'package:pulumi/pulumi.dart' as pulumi;

/// The protocol to use for the metastore service endpoint. If unspecified, defaults to THRIFT.
enum HiveMetastoreConfigEndpointProtocolMetastoreV1beta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  endpointProtocolUnspecified("ENDPOINT_PROTOCOL_UNSPECIFIED"),
  thrift("THRIFT"),
  grpc("GRPC");

  static HiveMetastoreConfigEndpointProtocolMetastoreV1beta fromValue(
    String value,
  ) => switch (value) {
    "ENDPOINT_PROTOCOL_UNSPECIFIED" => .endpointProtocolUnspecified,
    "THRIFT" => .thrift,
    "GRPC" => .grpc,
    _ => throw ArgumentError(
      'Unknown HiveMetastoreConfigEndpointProtocolMetastoreV1beta value: $value',
    ),
  };
}
