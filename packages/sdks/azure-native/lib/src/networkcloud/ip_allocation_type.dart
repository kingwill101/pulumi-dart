import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the IP address allocation, defaulted to "DualStack".
enum IpAllocationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIPV4("IPV4"),
  valueIPV6("IPV6"),
  valueDualStack("DualStack");

  static IpAllocationType fromValue(String value) => switch (value) {
    "IPV4" => .valueIPV4,
    "IPV6" => .valueIPV6,
    "DualStack" => .valueDualStack,
    _ => throw ArgumentError('Unknown IpAllocationType value: $value'),
  };
}
