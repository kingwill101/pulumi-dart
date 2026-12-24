import 'package:pulumi/pulumi.dart' as pulumi;

/// What action should be used to replace instances. See minimal_action.REPLACE
enum InstanceGroupManagerUpdatePolicyReplacementMethodComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  recreate("RECREATE"),
  substitute("SUBSTITUTE");

  static InstanceGroupManagerUpdatePolicyReplacementMethodComputeBeta fromValue(
    String value,
  ) => switch (value) {
    "RECREATE" => .recreate,
    "SUBSTITUTE" => .substitute,
    _ => throw ArgumentError(
      'Unknown InstanceGroupManagerUpdatePolicyReplacementMethodComputeBeta value: $value',
    ),
  };
}
