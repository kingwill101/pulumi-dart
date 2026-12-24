import 'package:pulumi/pulumi.dart' as pulumi;

enum CVSSIntegrityImpact(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  impactUnspecified("IMPACT_UNSPECIFIED"),
  impactHigh("IMPACT_HIGH"),
  impactLow("IMPACT_LOW"),
  impactNone("IMPACT_NONE"),
  impactPartial("IMPACT_PARTIAL"),
  impactComplete("IMPACT_COMPLETE");

  static CVSSIntegrityImpact fromValue(String value) => switch (value) {
    "IMPACT_UNSPECIFIED" => .impactUnspecified,
    "IMPACT_HIGH" => .impactHigh,
    "IMPACT_LOW" => .impactLow,
    "IMPACT_NONE" => .impactNone,
    "IMPACT_PARTIAL" => .impactPartial,
    "IMPACT_COMPLETE" => .impactComplete,
    _ => throw ArgumentError('Unknown CVSSIntegrityImpact value: $value'),
  };
}
