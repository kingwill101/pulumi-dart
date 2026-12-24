import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Internet protocol versions this policy-based route applies to. For this version, only IPV4 is supported.
enum FilterProtocolVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  protocolVersionUnspecified("PROTOCOL_VERSION_UNSPECIFIED"),
  ipv4("IPV4");

  static FilterProtocolVersion fromValue(String value) => switch (value) {
    "PROTOCOL_VERSION_UNSPECIFIED" => .protocolVersionUnspecified,
    "IPV4" => .ipv4,
    _ => throw ArgumentError('Unknown FilterProtocolVersion value: $value'),
  };
}
