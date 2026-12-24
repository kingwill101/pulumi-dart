import 'package:pulumi/pulumi.dart' as pulumi;

/// Principal type of the main principal.
enum PrincipalType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  application("Application"),
  user("User");

  static PrincipalType fromValue(String value) => switch (value) {
    "Application" => .application,
    "User" => .user,
    _ => throw ArgumentError('Unknown PrincipalType value: $value'),
  };
}
