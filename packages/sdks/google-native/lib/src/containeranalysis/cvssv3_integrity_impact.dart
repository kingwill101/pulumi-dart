import 'package:pulumi/pulumi.dart' as pulumi;

enum CVSSv3IntegrityImpact(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  impactUnspecified("IMPACT_UNSPECIFIED"),
  impactHigh("IMPACT_HIGH"),
  impactLow("IMPACT_LOW"),
  impactNone("IMPACT_NONE");

  static CVSSv3IntegrityImpact fromValue(String value) => switch (value) {
    "IMPACT_UNSPECIFIED" => .impactUnspecified,
    "IMPACT_HIGH" => .impactHigh,
    "IMPACT_LOW" => .impactLow,
    "IMPACT_NONE" => .impactNone,
    _ => throw ArgumentError('Unknown CVSSv3IntegrityImpact value: $value'),
  };
}
