import 'package:pulumi/pulumi.dart' as pulumi;

/// Defined in CVSS v3, CVSS v2
enum CVSSAttackComplexityContaineranalysisV1alpha1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  attackComplexityUnspecified("ATTACK_COMPLEXITY_UNSPECIFIED"),
  attackComplexityLow("ATTACK_COMPLEXITY_LOW"),
  attackComplexityHigh("ATTACK_COMPLEXITY_HIGH"),
  attackComplexityMedium("ATTACK_COMPLEXITY_MEDIUM");

  static CVSSAttackComplexityContaineranalysisV1alpha1 fromValue(
    String value,
  ) => switch (value) {
    "ATTACK_COMPLEXITY_UNSPECIFIED" => .attackComplexityUnspecified,
    "ATTACK_COMPLEXITY_LOW" => .attackComplexityLow,
    "ATTACK_COMPLEXITY_HIGH" => .attackComplexityHigh,
    "ATTACK_COMPLEXITY_MEDIUM" => .attackComplexityMedium,
    _ => throw ArgumentError(
      'Unknown CVSSAttackComplexityContaineranalysisV1alpha1 value: $value',
    ),
  };
}
