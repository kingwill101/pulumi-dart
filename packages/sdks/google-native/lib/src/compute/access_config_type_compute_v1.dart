import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of configuration. In accessConfigs (IPv4), the default and only option is ONE_TO_ONE_NAT. In ipv6AccessConfigs, the default and only option is DIRECT_IPV6.
enum AccessConfigTypeComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  directIpv6("DIRECT_IPV6"),
  oneToOneNat("ONE_TO_ONE_NAT");

  static AccessConfigTypeComputeV1 fromValue(String value) => switch (value) {
    "DIRECT_IPV6" => .directIpv6,
    "ONE_TO_ONE_NAT" => .oneToOneNat,
    _ => throw ArgumentError('Unknown AccessConfigTypeComputeV1 value: $value'),
  };
}
