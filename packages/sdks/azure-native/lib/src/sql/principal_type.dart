import 'package:pulumi/pulumi.dart' as pulumi;

/// Principal Type of the sever administrator.
enum PrincipalType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUser("User"),
  valueGroup("Group"),
  valueApplication("Application");

  static PrincipalType fromValue(String value) => switch (value) {
    "User" => .valueUser,
    "Group" => .valueGroup,
    "Application" => .valueApplication,
    _ => throw ArgumentError('Unknown PrincipalType value: $value'),
  };
}
