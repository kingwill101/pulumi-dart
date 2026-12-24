import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum IpFamily(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ipv4("ipv4"),
  ipv6("ipv6");

  static IpFamily fromValue(String value) => switch (value) {
    "ipv4" => .ipv4,
    "ipv6" => .ipv6,
    _ => throw ArgumentError('Unknown IpFamily value: $value'),
  };
}
