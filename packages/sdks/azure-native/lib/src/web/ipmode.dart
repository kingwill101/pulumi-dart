import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the IP mode of the app.
enum IPMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIPv4("IPv4"),
  valueIPv6("IPv6"),
  valueIPv4AndIPv6("IPv4AndIPv6");

  static IPMode fromValue(String value) => switch (value) {
    "IPv4" => .valueIPv4,
    "IPv6" => .valueIPv6,
    "IPv4AndIPv6" => .valueIPv4AndIPv6,
    _ => throw ArgumentError('Unknown IPMode value: $value'),
  };
}
