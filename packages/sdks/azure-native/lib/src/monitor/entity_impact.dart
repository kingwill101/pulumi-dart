import 'package:pulumi/pulumi.dart' as pulumi;

/// Impact of the entity in health state propagation
enum EntityImpact(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standard("Standard"),
  limited("Limited"),
  suppressed("Suppressed");

  static EntityImpact fromValue(String value) => switch (value) {
    "Standard" => .standard,
    "Limited" => .limited,
    "Suppressed" => .suppressed,
    _ => throw ArgumentError('Unknown EntityImpact value: $value'),
  };
}
