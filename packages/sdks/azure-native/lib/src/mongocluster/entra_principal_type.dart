import 'package:pulumi/pulumi.dart' as pulumi;

/// The principal type of the user.
enum EntraPrincipalType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  user("user"),
  servicePrincipal("servicePrincipal");

  static EntraPrincipalType fromValue(String value) => switch (value) {
    "user" => .user,
    "servicePrincipal" => .servicePrincipal,
    _ => throw ArgumentError('Unknown EntraPrincipalType value: $value'),
  };
}
