import 'package:pulumi/pulumi.dart' as pulumi;

enum SecurityPolicyDdosProtectionConfigDdosProtection(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  advanced("ADVANCED"),
  advancedPreview("ADVANCED_PREVIEW"),
  standard("STANDARD");

  static SecurityPolicyDdosProtectionConfigDdosProtection fromValue(
    String value,
  ) => switch (value) {
    "ADVANCED" => .advanced,
    "ADVANCED_PREVIEW" => .advancedPreview,
    "STANDARD" => .standard,
    _ => throw ArgumentError(
      'Unknown SecurityPolicyDdosProtectionConfigDdosProtection value: $value',
    ),
  };
}
