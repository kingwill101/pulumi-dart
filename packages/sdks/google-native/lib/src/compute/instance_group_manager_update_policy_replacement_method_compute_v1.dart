import 'package:pulumi/pulumi.dart' as pulumi;

/// What action should be used to replace instances. See minimal_action.REPLACE
enum InstanceGroupManagerUpdatePolicyReplacementMethodComputeV1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  recreate("RECREATE"),
  substitute("SUBSTITUTE");

  static InstanceGroupManagerUpdatePolicyReplacementMethodComputeV1 fromValue(
    String value,
  ) => switch (value) {
    "RECREATE" => .recreate,
    "SUBSTITUTE" => .substitute,
    _ => throw ArgumentError(
      'Unknown InstanceGroupManagerUpdatePolicyReplacementMethodComputeV1 value: $value',
    ),
  };
}
