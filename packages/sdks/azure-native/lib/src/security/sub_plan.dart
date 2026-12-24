import 'package:pulumi/pulumi.dart' as pulumi;

/// The available sub plans
enum SubPlan(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  p1("P1"),
  p2("P2");

  static SubPlan fromValue(String value) => switch (value) {
    "P1" => .p1,
    "P2" => .p2,
    _ => throw ArgumentError('Unknown SubPlan value: $value'),
  };
}
