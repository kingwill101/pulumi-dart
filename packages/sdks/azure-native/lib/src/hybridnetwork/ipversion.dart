import 'package:pulumi/pulumi.dart' as pulumi;

/// IP address version.
enum IPVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueIPv4("IPv4");

  static IPVersion fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "IPv4" => .valueIPv4,
    _ => throw ArgumentError('Unknown IPVersion value: $value'),
  };
}
