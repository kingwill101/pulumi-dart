import 'package:pulumi/pulumi.dart' as pulumi;

/// AAD principal type.
enum PrincipalType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueApplication("Application"),
  valueUser("User");

  static PrincipalType fromValue(String value) => switch (value) {
    "Application" => .valueApplication,
    "User" => .valueUser,
    _ => throw ArgumentError('Unknown PrincipalType value: $value'),
  };
}
