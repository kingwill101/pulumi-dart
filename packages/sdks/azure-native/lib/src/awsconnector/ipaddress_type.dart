import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum IPAddressType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dualstack("dualstack"),
  ipv4("ipv4");

  static IPAddressType fromValue(String value) => switch (value) {
    "dualstack" => .dualstack,
    "ipv4" => .ipv4,
    _ => throw ArgumentError('Unknown IPAddressType value: $value'),
  };
}
