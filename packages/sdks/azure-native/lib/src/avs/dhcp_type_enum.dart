import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of DHCP: SERVER or RELAY.
enum DhcpTypeEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sERVER("SERVER"),
  rELAY("RELAY");

  static DhcpTypeEnum fromValue(String value) => switch (value) {
    "SERVER" => .sERVER,
    "RELAY" => .rELAY,
    _ => throw ArgumentError('Unknown DhcpTypeEnum value: $value'),
  };
}
