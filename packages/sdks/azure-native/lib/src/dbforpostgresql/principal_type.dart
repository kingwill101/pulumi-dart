import 'package:pulumi/pulumi.dart' as pulumi;

enum PrincipalType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  user("user"),
  servicePrincipal("servicePrincipal"),
  group("group");

  static PrincipalType fromValue(String value) => switch (value) {
    "user" => .user,
    "servicePrincipal" => .servicePrincipal,
    "group" => .group,
    _ => throw ArgumentError('Unknown PrincipalType value: $value'),
  };
}
