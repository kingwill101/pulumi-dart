import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether the specific IP configuration is IPv4 or IPv6. Default is IPv4.
enum IPVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIPv4("IPv4"),
  valueIPv6("IPv6");

  static IPVersion fromValue(String value) => switch (value) {
    "IPv4" => .valueIPv4,
    "IPv6" => .valueIPv6,
    _ => throw ArgumentError('Unknown IPVersion value: $value'),
  };
}
