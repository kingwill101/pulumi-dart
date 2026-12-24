import 'package:pulumi/pulumi.dart' as pulumi;

/// The sku type.
enum SkuType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueEvolvedPacketCore("EvolvedPacketCore"),
  valueSDWAN("SDWAN"),
  valueFirewall("Firewall");

  static SkuType fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "EvolvedPacketCore" => .valueEvolvedPacketCore,
    "SDWAN" => .valueSDWAN,
    "Firewall" => .valueFirewall,
    _ => throw ArgumentError('Unknown SkuType value: $value'),
  };
}
