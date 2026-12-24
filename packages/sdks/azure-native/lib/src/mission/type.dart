import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the object id. We currently allow users, groups, and service principals
enum Type(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUser("User"),
  valueGroup("Group"),
  valueServicePrincipal("ServicePrincipal");

  static Type fromValue(String value) => switch (value) {
    "User" => .valueUser,
    "Group" => .valueGroup,
    "ServicePrincipal" => .valueServicePrincipal,
    _ => throw ArgumentError('Unknown Type value: $value'),
  };
}
