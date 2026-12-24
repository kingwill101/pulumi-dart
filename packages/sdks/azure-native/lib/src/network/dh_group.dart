import 'package:pulumi/pulumi.dart' as pulumi;

/// The DH Group used in IKE Phase 1 for initial SA.
enum DhGroup(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueDHGroup1("DHGroup1"),
  valueDHGroup2("DHGroup2"),
  valueDHGroup14("DHGroup14"),
  valueDHGroup2048("DHGroup2048"),
  valueECP256("ECP256"),
  valueECP384("ECP384"),
  valueDHGroup24("DHGroup24");

  static DhGroup fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "DHGroup1" => .valueDHGroup1,
    "DHGroup2" => .valueDHGroup2,
    "DHGroup14" => .valueDHGroup14,
    "DHGroup2048" => .valueDHGroup2048,
    "ECP256" => .valueECP256,
    "ECP384" => .valueECP384,
    "DHGroup24" => .valueDHGroup24,
    _ => throw ArgumentError('Unknown DhGroup value: $value'),
  };
}
