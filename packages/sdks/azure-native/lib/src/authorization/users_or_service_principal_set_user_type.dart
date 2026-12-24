import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of user.
enum UsersOrServicePrincipalSetUserType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  user("User"),
  group("Group"),
  servicePrincipal("ServicePrincipal");

  static UsersOrServicePrincipalSetUserType fromValue(String value) =>
      switch (value) {
        "User" => .user,
        "Group" => .group,
        "ServicePrincipal" => .servicePrincipal,
        _ => throw ArgumentError(
          'Unknown UsersOrServicePrincipalSetUserType value: $value',
        ),
      };
}
