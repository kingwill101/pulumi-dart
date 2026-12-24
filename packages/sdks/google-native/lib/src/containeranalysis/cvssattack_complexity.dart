import 'package:pulumi/pulumi.dart' as pulumi;

enum CVSSAttackComplexity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  attackComplexityUnspecified("ATTACK_COMPLEXITY_UNSPECIFIED"),
  attackComplexityLow("ATTACK_COMPLEXITY_LOW"),
  attackComplexityHigh("ATTACK_COMPLEXITY_HIGH"),
  attackComplexityMedium("ATTACK_COMPLEXITY_MEDIUM");

  static CVSSAttackComplexity fromValue(String value) => switch (value) {
    "ATTACK_COMPLEXITY_UNSPECIFIED" => .attackComplexityUnspecified,
    "ATTACK_COMPLEXITY_LOW" => .attackComplexityLow,
    "ATTACK_COMPLEXITY_HIGH" => .attackComplexityHigh,
    "ATTACK_COMPLEXITY_MEDIUM" => .attackComplexityMedium,
    _ => throw ArgumentError('Unknown CVSSAttackComplexity value: $value'),
  };
}
