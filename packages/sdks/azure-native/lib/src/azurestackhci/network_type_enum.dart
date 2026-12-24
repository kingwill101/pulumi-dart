import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the network
enum NetworkTypeEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNAT("NAT"),
  valueTransparent("Transparent"),
  valueL2Bridge("L2Bridge"),
  valueL2Tunnel("L2Tunnel"),
  valueICS("ICS"),
  valuePrivate("Private"),
  valueOverlay("Overlay"),
  valueInternal("Internal"),
  valueMirrored("Mirrored");

  static NetworkTypeEnum fromValue(String value) => switch (value) {
    "NAT" => .valueNAT,
    "Transparent" => .valueTransparent,
    "L2Bridge" => .valueL2Bridge,
    "L2Tunnel" => .valueL2Tunnel,
    "ICS" => .valueICS,
    "Private" => .valuePrivate,
    "Overlay" => .valueOverlay,
    "Internal" => .valueInternal,
    "Mirrored" => .valueMirrored,
    _ => throw ArgumentError('Unknown NetworkTypeEnum value: $value'),
  };
}
