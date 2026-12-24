import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the owner the incident is assigned to.
enum OwnerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueUser("User"),
  valueGroup("Group");

  static OwnerType fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "User" => .valueUser,
    "Group" => .valueGroup,
    _ => throw ArgumentError('Unknown OwnerType value: $value'),
  };
}
