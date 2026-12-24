import 'package:pulumi/pulumi.dart' as pulumi;

/// Only valid when networkEndpointType is "GCE_VM_IP_PORT" and the NEG is regional.
enum NetworkEndpointGroupClientPortMappingMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  clientPortPerEndpoint("CLIENT_PORT_PER_ENDPOINT"),
  portMappingDisabled("PORT_MAPPING_DISABLED");

  static NetworkEndpointGroupClientPortMappingMode fromValue(String value) =>
      switch (value) {
        "CLIENT_PORT_PER_ENDPOINT" => .clientPortPerEndpoint,
        "PORT_MAPPING_DISABLED" => .portMappingDisabled,
        _ => throw ArgumentError(
          'Unknown NetworkEndpointGroupClientPortMappingMode value: $value',
        ),
      };
}
