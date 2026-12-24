import 'package:pulumi/pulumi.dart' as pulumi;

/// Advertise Mode
enum AdvertiseMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aRP("ARP"),
  bGP("BGP"),
  both("Both");

  static AdvertiseMode fromValue(String value) => switch (value) {
    "ARP" => .aRP,
    "BGP" => .bGP,
    "Both" => .both,
    _ => throw ArgumentError('Unknown AdvertiseMode value: $value'),
  };
}
