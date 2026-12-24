import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the member (user, group)
enum PlanMemberType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUser("User"),
  valueGroup("Group");

  static PlanMemberType fromValue(String value) => switch (value) {
    "User" => .valueUser,
    "Group" => .valueGroup,
    _ => throw ArgumentError('Unknown PlanMemberType value: $value'),
  };
}
