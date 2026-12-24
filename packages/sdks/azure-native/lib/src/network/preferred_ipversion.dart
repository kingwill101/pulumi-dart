import 'package:pulumi/pulumi.dart' as pulumi;

/// The preferred IP version to use in test evaluation. The connection monitor may choose to use a different version depending on other parameters.
enum PreferredIPVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIPv4("IPv4"),
  valueIPv6("IPv6");

  static PreferredIPVersion fromValue(String value) => switch (value) {
    "IPv4" => .valueIPv4,
    "IPv6" => .valueIPv6,
    _ => throw ArgumentError('Unknown PreferredIPVersion value: $value'),
  };
}
