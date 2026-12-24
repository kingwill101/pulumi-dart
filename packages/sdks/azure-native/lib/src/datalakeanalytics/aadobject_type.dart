import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of AAD object the object identifier refers to.
enum AADObjectType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUser("User"),
  valueGroup("Group"),
  valueServicePrincipal("ServicePrincipal");

  static AADObjectType fromValue(String value) => switch (value) {
    "User" => .valueUser,
    "Group" => .valueGroup,
    "ServicePrincipal" => .valueServicePrincipal,
    _ => throw ArgumentError('Unknown AADObjectType value: $value'),
  };
}
