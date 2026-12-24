import 'package:pulumi/pulumi.dart' as pulumi;

/// The IP version to use for cluster networking and IP assignment.
enum IpFamily(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIPv4("IPv4"),
  valueIPv6("IPv6");

  static IpFamily fromValue(String value) => switch (value) {
    "IPv4" => .valueIPv4,
    "IPv6" => .valueIPv6,
    _ => throw ArgumentError('Unknown IpFamily value: $value'),
  };
}
