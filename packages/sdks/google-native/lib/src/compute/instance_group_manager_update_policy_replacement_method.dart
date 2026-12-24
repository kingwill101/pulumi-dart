import 'package:pulumi/pulumi.dart' as pulumi;

/// What action should be used to replace instances. See minimal_action.REPLACE
enum InstanceGroupManagerUpdatePolicyReplacementMethod(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  recreate("RECREATE"),
  substitute("SUBSTITUTE");

  static InstanceGroupManagerUpdatePolicyReplacementMethod fromValue(
    String value,
  ) => switch (value) {
    "RECREATE" => .recreate,
    "SUBSTITUTE" => .substitute,
    _ => throw ArgumentError(
      'Unknown InstanceGroupManagerUpdatePolicyReplacementMethod value: $value',
    ),
  };
}
