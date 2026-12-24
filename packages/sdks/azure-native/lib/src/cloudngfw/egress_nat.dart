import 'package:pulumi/pulumi.dart' as pulumi;

/// Enable egress NAT, enabled by default
enum EgressNat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDISABLED("DISABLED"),
  valueENABLED("ENABLED");

  static EgressNat fromValue(String value) => switch (value) {
    "DISABLED" => .valueDISABLED,
    "ENABLED" => .valueENABLED,
    _ => throw ArgumentError('Unknown EgressNat value: $value'),
  };
}
