import 'package:pulumi/pulumi.dart' as pulumi;

enum CVSSv3AttackComplexityContaineranalysisV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  attackComplexityUnspecified("ATTACK_COMPLEXITY_UNSPECIFIED"),
  attackComplexityLow("ATTACK_COMPLEXITY_LOW"),
  attackComplexityHigh("ATTACK_COMPLEXITY_HIGH");

  static CVSSv3AttackComplexityContaineranalysisV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "ATTACK_COMPLEXITY_UNSPECIFIED" => .attackComplexityUnspecified,
    "ATTACK_COMPLEXITY_LOW" => .attackComplexityLow,
    "ATTACK_COMPLEXITY_HIGH" => .attackComplexityHigh,
    _ => throw ArgumentError(
      'Unknown CVSSv3AttackComplexityContaineranalysisV1beta1 value: $value',
    ),
  };
}
