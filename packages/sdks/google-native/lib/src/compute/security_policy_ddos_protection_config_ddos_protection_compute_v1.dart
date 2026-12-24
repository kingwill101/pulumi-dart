import 'package:pulumi/pulumi.dart' as pulumi;

enum SecurityPolicyDdosProtectionConfigDdosProtectionComputeV1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  advanced("ADVANCED"),
  standard("STANDARD");

  static SecurityPolicyDdosProtectionConfigDdosProtectionComputeV1 fromValue(
    String value,
  ) => switch (value) {
    "ADVANCED" => .advanced,
    "STANDARD" => .standard,
    _ => throw ArgumentError(
      'Unknown SecurityPolicyDdosProtectionConfigDdosProtectionComputeV1 value: $value',
    ),
  };
}
