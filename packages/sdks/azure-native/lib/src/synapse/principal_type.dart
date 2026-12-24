import 'package:pulumi/pulumi.dart' as pulumi;

/// Principal type.
enum PrincipalType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueApp("App"),
  valueGroup("Group"),
  valueUser("User");

  static PrincipalType fromValue(String value) => switch (value) {
    "App" => .valueApp,
    "Group" => .valueGroup,
    "User" => .valueUser,
    _ => throw ArgumentError('Unknown PrincipalType value: $value'),
  };
}
