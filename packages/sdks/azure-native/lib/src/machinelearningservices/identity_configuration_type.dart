import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Specifies the type of identity framework.
enum IdentityConfigurationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  managed("Managed"),
  aMLToken("AMLToken"),
  userIdentity("UserIdentity");

  static IdentityConfigurationType fromValue(String value) => switch (value) {
    "Managed" => .managed,
    "AMLToken" => .aMLToken,
    "UserIdentity" => .userIdentity,
    _ => throw ArgumentError('Unknown IdentityConfigurationType value: $value'),
  };
}
