import 'package:pulumi/pulumi.dart' as pulumi;

/// Vpn link connection mode.
enum VpnLinkConnectionMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDefault("Default"),
  valueResponderOnly("ResponderOnly"),
  valueInitiatorOnly("InitiatorOnly");

  static VpnLinkConnectionMode fromValue(String value) => switch (value) {
    "Default" => .valueDefault,
    "ResponderOnly" => .valueResponderOnly,
    "InitiatorOnly" => .valueInitiatorOnly,
    _ => throw ArgumentError('Unknown VpnLinkConnectionMode value: $value'),
  };
}
