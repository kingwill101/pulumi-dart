import 'package:pulumi/pulumi.dart' as pulumi;

enum IpAddressType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ipv4("ipv4"),
  dualstack("dualstack"),
  dualstackWithoutPublicIpv4("dualstack-without-public-ipv4");

  static IpAddressType fromValue(String value) => switch (value) {
    "ipv4" => .ipv4,
    "dualstack" => .dualstack,
    "dualstack-without-public-ipv4" => .dualstackWithoutPublicIpv4,
    _ => throw ArgumentError('Unknown IpAddressType value: $value'),
  };
}
