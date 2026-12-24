import 'package:pulumi/pulumi.dart' as pulumi;

enum SecurityPolicyDdosProtectionConfigDdosProtectionComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  advanced("ADVANCED"),
  advancedPreview("ADVANCED_PREVIEW"),
  standard("STANDARD");

  static SecurityPolicyDdosProtectionConfigDdosProtectionComputeBeta fromValue(
    String value,
  ) => switch (value) {
    "ADVANCED" => .advanced,
    "ADVANCED_PREVIEW" => .advancedPreview,
    "STANDARD" => .standard,
    _ => throw ArgumentError(
      'Unknown SecurityPolicyDdosProtectionConfigDdosProtectionComputeBeta value: $value',
    ),
  };
}
