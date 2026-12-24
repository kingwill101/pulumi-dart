import 'package:pulumi/pulumi.dart' as pulumi;

/// Kind of the authentication setting
enum AuthenticationKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  managedIdentity("ManagedIdentity");

  static AuthenticationKind fromValue(String value) => switch (value) {
    "ManagedIdentity" => .managedIdentity,
    _ => throw ArgumentError('Unknown AuthenticationKind value: $value'),
  };
}
