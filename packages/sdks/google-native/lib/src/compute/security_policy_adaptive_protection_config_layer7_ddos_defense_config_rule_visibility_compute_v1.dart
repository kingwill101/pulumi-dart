import 'package:pulumi/pulumi.dart' as pulumi;

/// Rule visibility can be one of the following: STANDARD - opaque rules. (default) PREMIUM - transparent rules. This field is only supported in Global Security Policies of type CLOUD_ARMOR.
enum SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigRuleVisibilityComputeV1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  premium("PREMIUM"),
  standard("STANDARD");

  static SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigRuleVisibilityComputeV1
  fromValue(String value) => switch (value) {
    "PREMIUM" => .premium,
    "STANDARD" => .standard,
    _ => throw ArgumentError(
      'Unknown SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigRuleVisibilityComputeV1 value: $value',
    ),
  };
}
