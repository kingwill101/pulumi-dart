import 'package:pulumi/pulumi.dart' as pulumi;

/// The approver type.
enum JitApproverType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUser("user"),
  valueGroup("group");

  static JitApproverType fromValue(String value) => switch (value) {
    "user" => .valueUser,
    "group" => .valueGroup,
    _ => throw ArgumentError('Unknown JitApproverType value: $value'),
  };
}
