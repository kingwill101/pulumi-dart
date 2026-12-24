import 'package:pulumi/pulumi.dart' as pulumi;

enum CVSSv3ConfidentialityImpactContaineranalysisV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  impactUnspecified("IMPACT_UNSPECIFIED"),
  impactHigh("IMPACT_HIGH"),
  impactLow("IMPACT_LOW"),
  impactNone("IMPACT_NONE");

  static CVSSv3ConfidentialityImpactContaineranalysisV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "IMPACT_UNSPECIFIED" => .impactUnspecified,
    "IMPACT_HIGH" => .impactHigh,
    "IMPACT_LOW" => .impactLow,
    "IMPACT_NONE" => .impactNone,
    _ => throw ArgumentError(
      'Unknown CVSSv3ConfidentialityImpactContaineranalysisV1beta1 value: $value',
    ),
  };
}
