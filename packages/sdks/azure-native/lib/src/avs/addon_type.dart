import 'package:pulumi/pulumi.dart' as pulumi;

/// Addon type
enum AddonType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sRM("SRM"),
  vR("VR"),
  hCX("HCX"),
  arc("Arc");

  static AddonType fromValue(String value) => switch (value) {
    "SRM" => .sRM,
    "VR" => .vR,
    "HCX" => .hCX,
    "Arc" => .arc,
    _ => throw ArgumentError('Unknown AddonType value: $value'),
  };
}
