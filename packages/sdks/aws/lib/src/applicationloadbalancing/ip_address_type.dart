import 'package:pulumi/pulumi.dart' as pulumi;

enum IpAddressType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ipv4("ipv4"),
  dualstack("dualstack");

  static IpAddressType fromValue(String value) => switch (value) {
    "ipv4" => .ipv4,
    "dualstack" => .dualstack,
    _ => throw ArgumentError('Unknown IpAddressType value: $value'),
  };
}
