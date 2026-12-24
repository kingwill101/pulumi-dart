import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates what public IP type to create - IPv4 (default), or DualStack (both IPv4 and IPv6)
enum PublicIPType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIPv4("IPv4"),
  valueDualStack("DualStack");

  static PublicIPType fromValue(String value) => switch (value) {
    "IPv4" => .valueIPv4,
    "DualStack" => .valueDualStack,
    _ => throw ArgumentError('Unknown PublicIPType value: $value'),
  };
}
